package cmd

import (
	"fmt"
	"os"

	"github.com/alexhokl/helper/cli"
	"github.com/spf13/cobra"
	"github.com/spf13/viper"
)

// AppName is the name of this application, used for the config directory name
// and the environment variable prefix. Configuration is read from
// <user config dir>/blood-test/config.yaml, which resolves to
// ~/Library/Application Support/blood-test on macOS and ~/.config/blood-test on Linux.
const AppName = "blood-test"

// annotationRequiresService marks a command as requiring a connection to a
// running server. Only commands carrying this annotation are subject to the
// "service" flag validation in PersistentPreRunE; server-side commands such as
// serve are therefore not forced to supply a client-only flag.
const annotationRequiresService = "requiresService"

type rootOptions struct {
	cfgFile                 string
	serviceURI              string
	allowInsecureConnection bool
	verbose                 bool
	output                  string
}

var rootOpts rootOptions

// rootCmd represents the base command when called without any subcommands
var rootCmd = &cobra.Command{
	Use:   AppName,
	Short: "Records blood test results",
	Long: `blood-test records the values of blood test reports and shows how each
test changes over time.

It records what the lab printed. It does not interpret a result beyond
comparing it with the reference range the lab printed next to it.`,
	SilenceUsage: true,
	PersistentPreRunE: func(cmd *cobra.Command, _ []string) error {
		bindEnvironmentVariablesToRootOptions(&rootOpts)
		if err := validateOutputFormat(rootOpts.output); err != nil {
			return err
		}
		if requiresService(cmd) && rootOpts.serviceURI == "" {
			return fmt.Errorf("required flag \"service\" not set (use --service flag, BLOOD_TEST_SERVICE env var, or set \"service\" in config file)")
		}
		return nil
	},
}

// Execute adds all child commands to the root command and sets flags appropriately.
// This is called by main.main(). It only needs to happen once to the rootCmd.
func Execute() {
	// Cobra has already reported the error, so only the exit status is left to
	// set. Without this the shell cannot tell a failed command from a
	// successful one.
	if err := rootCmd.Execute(); err != nil {
		os.Exit(1)
	}
}

func init() {
	cobra.OnInitialize(initConfig)

	persistentFlags := rootCmd.PersistentFlags()
	persistentFlags.StringVar(&rootOpts.cfgFile, "config", "", fmt.Sprintf("config file (default is <user config dir>/%s/config.yaml)", AppName))
	persistentFlags.StringVarP(&rootOpts.serviceURI, "service", "s", "", "URI of the service to connect to")
	persistentFlags.BoolVarP(&rootOpts.allowInsecureConnection, "insecure", "i", false, "Allow insecure connection to the service")
	persistentFlags.BoolVarP(&rootOpts.verbose, "verbose", "v", false, "Enable verbose output")
	persistentFlags.StringVarP(&rootOpts.output, "output", "o", outputTable, "Output format: table or json")

	_ = viper.BindPFlag("config", persistentFlags.Lookup("config"))
	_ = viper.BindPFlag("service", persistentFlags.Lookup("service"))
	_ = viper.BindPFlag("insecure", persistentFlags.Lookup("insecure"))
	_ = viper.BindPFlag("verbose", persistentFlags.Lookup("verbose"))
}

func initConfig() {
	cli.ConfigureViper(rootOpts.cfgFile, AppName, rootOpts.verbose, "")
}

// requiresService reports whether the given command needs a service URI to be
// configured before it can run.
func requiresService(cmd *cobra.Command) bool {
	if cmd == nil {
		return false
	}
	return cmd.Annotations[annotationRequiresService] == "true"
}

// bindEnvironmentVariablesToRootOptions fills in any root option that was not
// supplied on the command line from viper (config file or environment).
func bindEnvironmentVariablesToRootOptions(opts *rootOptions) {
	if opts.cfgFile == "" {
		opts.cfgFile = viper.GetString("config")
	}
	if opts.serviceURI == "" {
		opts.serviceURI = viper.GetString("service")
	}
	if !opts.allowInsecureConnection {
		opts.allowInsecureConnection = viper.GetBool("insecure")
	}
	if !opts.verbose {
		opts.verbose = viper.GetBool("verbose")
	}
}
