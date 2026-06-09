/*------------------------------------------------------------------------------
 * File          : NeuralNet_if.sv
 * Project       : Ver_MLExpt
 * Author        : goel
 * Creation date : Feb 10, 2019
 * Description   :
 *------------------------------------------------------------------------------*/

interface NeuralNet_if;

logic clk, rst, Learn, Classify;
logic [31:0] InData;
logic [7:0] result;

endinterface : NeuralNet_if

