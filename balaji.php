if (Vote::where('poll_id', $pollId)->where('ip_address', $ip)->exists()) {
    return response()->json(['error' => 'You have already voted.'], 400);
}