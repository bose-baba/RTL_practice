package type_pkg;
  typedef logic [7:0] byte_t;
endpackage : type_pkg

package function_pkg;
  import type_pkg::byte_t; // Import 'byte_t' type specifically from 'type_pkg'

  function automatic byte_t increment_byte(input byte_t b);
    return b + 1;
  endfunction : increment_byte
endpackage : function_pkg