module invert_button (n_button, button);

output 	n_button;
input 	button;
assign 	n_button = ~ button;

endmodule

