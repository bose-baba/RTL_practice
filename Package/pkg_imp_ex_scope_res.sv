package config_pkg;
  parameter int DATA_WIDTH = 32; // Parameter for data width
  const string VERSION_STRING = "1.0"; // Constant version string
endpackage : config_pkg

package task_utils_pkg;
  task display_config();
    $display("Data Width: %0d bits", config_pkg::DATA_WIDTH); // Explicit scope resolution to access 'DATA_WIDTH'
    $display("Version: %s", config_pkg::VERSION_STRING);     // Explicit scope resolution to access 'VERSION_STRING'
  endtask : display_config
endpackage : task_utils_pkg