#pragma once
#include <string>
#include <vector>
#include <fstream>
#include <cmath>
namespace Binary {
	void encrypt(std::string input);
	void decrypt(std::string input);
	std::string binS(int input);
	int decS(std::string input);
}