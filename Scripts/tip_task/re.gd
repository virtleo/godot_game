extends Node

signal request_end(response: String)

var headers=["Authorization: Bearer VYArTfARbUmwFdudFRPb:GAPmeipJtbDWdiCvwPta",
"Content-Type: application/json"]

var data={
	"model": "lite",
	"messages": [
		{
			"role": "system",
			"content": "你是知识渊博的助理"
		}
	],
}

var url="https://spark-api-open.xf-yun.com/v1/chat/completions"

func _ready():
	$HTTPRequest.request_completed.connect(_on_http_request_request_completed)
	#test_conversation()

func test_conversation():
	print("你能告诉我一个有趣的事吗？")
	var response1 = await request("你能告诉我一个有趣的事吗？")
	print(response1)
	
	print("详细说说？")
	var response2 = await request("详细说说？")
	print(response2)

func request(word):
	data["messages"].append({"role": "user","content":word})
	var new_request = HTTPRequest.new()
	add_child(new_request)
	new_request.request_completed.connect(_on_http_request_request_completed)
	
	var error = new_request.request(url, headers, HTTPClient.METHOD_POST, JSON.stringify(data))
	if error != OK:
		return "请求失败"
	var response = await self.request_end
	new_request.queue_free()
	return response
	
func _on_http_request_request_completed(result, response_code, headers, body):
	#print(response_code)
	#print(body.get_string_from_utf8())
	var json = JSON.parse_string(body.get_string_from_utf8())
	if json and json.has("choices"):
		var answer=json["choices"][0]["message"]
		data["messages"].append(answer)
		request_end.emit(answer["content"])
	else:
		request_end.emit("响应解析失败")
