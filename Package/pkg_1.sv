package math_utils_pkg; // Package name with '_pkg' suffix for convention

  // 1. Type Definition: Custom data type for words
  typedef logic [31:0] word_t; // Defines 'word_t' as a 32-bit logic type

  // 2. Constant: Definition of Pi constant
  const real PI = 3.1415926535; // Defines a constant 'PI' of type 'real'

  // 3. Function Declaration: Function to add two words
  function automatic word_t add_words(input word_t a, input word_t b); // 'automatic' for re-entrant function
    return a + b; // Returns the sum of the two input words
  endfunction : add_words // Named function end for clarity

  // 4. Task Declaration: Task to print a labeled result
  task print_labeled_result(input string label, input word_t value);
    $display("%s: 0x%h", label, value); // Displays a label and the hexadecimal value
  endtask : print_labeled_result // Named task end for clarity

endpackage : math_utils_pkg // Named package end for clarity
