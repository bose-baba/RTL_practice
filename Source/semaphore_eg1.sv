module semaphore_eg1;
    semaphore sem = new(1);
    integer shared_data = 0;

    initial begin: process_one
        $display("[%0t] Process 1: Waiting to acquire semaphore", $time);
        sem.get(1);
        $display("[%0t] Process 1: Acquired semaphore, accessing shared data", $time);
        shared_data += 1;
        $display("[%0t] Process 1: Updated shared data to %0d", $time, shared_data);
        #10; // Simulate some processing time
        sem.put(1);
        $display("[%0t] Process 1: Released semaphore", $time);
    end

    initial begin: process_two
        #20;
        $display("[%0t] Process 2: Waiting to acquire semaphore", $time);
        sem.get(1);
        $display("[%0t] Process 2: Acquired semaphore, accessing shared data", $time);
        shared_data += 2;
        $display("[%0t] Process 2: Updated shared data to %0d", $time, shared_data);
        #10; // Simulate some processing time
        sem.put(1);
        $display("[%0t] Process 2: Released semaphore", $time);
    end

    initial begin
        #50;
        $finish;
    end


endmodule