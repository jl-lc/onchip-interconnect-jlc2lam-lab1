#TODO: allow larger bitwidths + parameter override, make it an actual parser

import argparse
import csv
import os
import json
import pathlib

parser = argparse.ArgumentParser()
parser.add_argument('-f', dest='inputFile', required=True);
parser.add_argument('-s', dest='signalFile', required=True); #defined
parser.add_argument('-o', dest='outputDirectory', default = './');

args = parser.parse_args()

inFilePath = os.path.abspath(args.inputFile)

# Load and create all stim files
with open(args.signalFile, 'r') as sigFp:
    signals = json.load(sigFp)["stim_sigs"];


# Create and change directory to output directory
pathlib.Path(args.outputDirectory).mkdir(parents=True, exist_ok=True)
os.chdir(args.outputDirectory)

# Create all files
stim_gen = dict();
for sig, expr in signals.items():
    sig_f = open(f'{sig}.stim', 'w')
    sig_f.write("0 0\n")
    stim_gen[sig] = (expr, sig_f)

# Process csv, write to stim files
with open(inFilePath, 'r') as inFile:
    in_csv = csv.reader(inFile)
    signals = next(in_csv)

    print(f"Writing contents of {args.inputFile} to stim file")

    genVars = dict();
    curTime = 1

    for row in in_csv:
        #set entry in genVars according to
        for i in range(len(row)):
            genVars[signals[i]] = int(row[i])

        #write new entry to each file
        for expr, fp in stim_gen.values():
            val = int(eval(expr, {}, genVars))

            fp.write(f'{curTime-1}.1e-9 {val}\n')
            fp.write(f'{curTime}e-9 {val}\n')

        curTime += 1
