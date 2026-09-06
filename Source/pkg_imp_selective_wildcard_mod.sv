module import_example_module;
  // 1. Specific Item Imports: Import 'byte_t' type and 'increment_byte' function
  import type_pkg::byte_t;
  import function_pkg::increment_byte;

  // Uncomment to see wildcard import example:
  // import function_pkg::*; // Wildcard import from 'function_pkg' - also imports 'byte_t' indirectly because 'function_pkg' imports it

  initial begin
    byte_t my_byte = 8'h0F; // Use 'byte_t' type directly (imported)
    byte_t incremented_byte;

    incremented_byte = increment_byte(my_byte); // Call 'increment_byte' function directly (imported)
    $display("Original byte: %h, Incremented byte: %h", my_byte, incremented_byte);

    // If using wildcard import for 'function_pkg', you can still use 'byte_t' because 'function_pkg' imports it.
    // If NOT using wildcard import for 'function_pkg', and 'import type_pkg::byte_t;' is commented out,
    // then 'byte_t' would be unresolved unless you use explicit scope resolution (type_pkg::byte_t).
  end
endmodule : import_example_module
