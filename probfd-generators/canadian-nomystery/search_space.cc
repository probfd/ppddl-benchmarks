#include "search_space.h"

#include <cassert>
#include <iostream>

using namespace std;

SearchNode::SearchNode(State* state, SearchNodeInfo &info_) :
	state_buffer(state), info(info_) {
}

State SearchNode::get_state() const {
	return (*state_buffer);
}

bool SearchNode::is_open() const {
	return info.status == SearchNodeInfo::OPEN;
}

bool SearchNode::is_closed() const {
	return info.status == SearchNodeInfo::CLOSED;
}

bool SearchNode::is_dead_end() const {
	return info.status == SearchNodeInfo::DEAD_END;
}

int SearchNode::get_h() const {
	return info.h;
}

void SearchNode::open_initial(int h) {
	assert(info.status == SearchNodeInfo::NEW);
	info.status = SearchNodeInfo::OPEN;
	info.h = h;
}

void SearchNode::open(int h) {
	assert(info.status == SearchNodeInfo::NEW);
	info.status = SearchNodeInfo::OPEN;
	info.h = h;
}

void SearchNode::reopen(int h) {
	// Must never reopen closed nodes with consistent heuristics.
	assert(info.status == SearchNodeInfo::OPEN);
	info.status = SearchNodeInfo::OPEN;
	info.h = h;
}

void SearchNode::close() {
	assert(info.status == SearchNodeInfo::OPEN);
	info.status = SearchNodeInfo::CLOSED;
}

void SearchNode::mark_as_dead_end() {
	assert(info.status == SearchNodeInfo::NEW);
	info.status = SearchNodeInfo::DEAD_END;
}

void SearchNode::dump() {
	state_buffer->dump();
}

int SearchSpace::size() const {
	return static_cast<int>(nodes->size());
}

SearchNode SearchSpace::get_node(const State* state) {
	static SearchNodeInfo default_info;

	auto result = nodes->insert(make_pair(StateProxy(state), default_info));

	if (result.second) {
		// This is a new entry: Must give the state permanent lifetime.
		result.first->first.make_permanent();
	}

	auto iter = result.first;
	return SearchNode(iter->first.state_data, iter->second);
}

void SearchSpace::dump() {
	for (auto iter = nodes->begin(); iter != nodes->end(); iter++) {
		iter->first.state_data->dump();
		cout << " h: " << iter->second.h << endl;
	}
}

void SearchSpace::statistics() const {
	cout << "search space hash size: " << nodes->size() << endl;
	cout << "search space hash bucket count: " << nodes->bucket_count() << endl;
}
