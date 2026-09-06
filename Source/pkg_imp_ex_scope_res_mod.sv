module scope_resolution_module;
  initial begin
    task_utils_pkg::display_config(); // Explicit scope resolution to call 'display_config' task

    $display("Data Width (again, using explicit scope): %0d", config_pkg::DATA_WIDTH); // Access 'DATA_WIDTH' directly using scope resolution
  end
endmodule : scope_resolution_module
