/*
 * logger.cc
 *
 *  Created on: Oct 28, 2011
 *      Author: hootan
 */
#include "logger.h"

#include <iostream>
#include <sstream>
#include <string>
#include <utility>

using namespace std;

Logger::Logger(string name_, Priority priority_, ostream &out_)
        : name(std::move(name_)), out(out_), priority(priority_) {}

Logger::Logger(const char *name_, Priority priority_, ostream &out_)
        : name(name_), out(out_), priority(priority_) {}

Logger::~Logger() = default;

void Logger::output(const string& priority_, const string& str) const {
    out << name << " " << priority_ << " " << str << endl;
}

void Logger::output(const string& priority_, stringstream &ss) const {
    out << name << " " << priority_ << " " << ss.str() << endl;
}

void Logger::debug(const string& str) const {
    if (priority <= DEBUG) {
        output("DEBUG", str);
    }
}

void Logger::debug(const char *str) const {
    if (priority <= DEBUG) {
        output("DEBUG", string(str));
    }
}

void Logger::debug(vector<int> &input) const {
    if (priority <= DEBUG) {
        output("DEBUG",
               to_string<vector<int>::iterator, int>(input.begin(), input.end()));
    }
}

void Logger::debug(vector<vector<int>> &input) const {
    if (priority <= DEBUG) {
        for (auto & i : input) {
            debug(i);
        }
    }
}

void Logger::info(const string& str) const {
    if (priority <= INFO) {
        output("INFO", str);
    }
}

void Logger::debug(stringstream &str) const {
    if (priority <= DEBUG) {
        output("DEBUG", str);
    }
}

void Logger::info(stringstream &str) const {
    if (priority <= INFO) {
        output("INFO", str);
    }
}
