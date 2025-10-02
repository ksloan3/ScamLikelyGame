extends Node2D
const SPEED:int = 30

var email_dialogue_scene_resource = preload("res://Emailthings/scenes/email_dialogue_screen.tscn")
var email_dialogue_instance: Node = null
#Labels
@onready var top_label: Label = $ColorRect2/topLabel
@onready var label_2: Label = $ScrollContainer/VBoxContainer/mainLabel/Label2
@onready var label_4: Label = $ScrollContainer/VBoxContainer/mainLabel/Label4
@onready var label_3: Label = $ScrollContainer/VBoxContainer/mainLabel/Label3
@onready var label_1: Label = $ScrollContainer/VBoxContainer/mainLabel/Label1
@onready var win_loose_label: Label = $endScene/ColorRect4/win_looseLabel


@onready var end_scene: Control = $endScene
@onready var main_label: Label = $ScrollContainer/VBoxContainer/mainLabel

# Buttons
@onready var part_1: Button = $ScrollContainer/VBoxContainer/mainLabel/part1
@onready var part_2: Button = $ScrollContainer/VBoxContainer/mainLabel/part2
@onready var part_3: Button = $ScrollContainer/VBoxContainer/mainLabel/part3
@onready var part_4: Button = $ScrollContainer/VBoxContainer/mainLabel/part4
@onready var send_button: Button = $"ColorRect3/Send Button"

var part_buttons: Array[Button]
var part_labels: Array[Label]

var num_correct :int
	
var victim_carl = {
	"name": "Carl Jenkins",
	"email_subject": "Important: Required Action for Secure Access to Your Retirement Account",
	"email_body": 
		"Dear Mr. Jenkins,
		We are reaching out to ensure uninterrupted access to your retirement account following recent federal security updates for senior financial users.,
		
		
		
		Failure to comply with this verification may result in temporary restrictions on withdrawals and balance visibility.,
		To begin the verification process, we kindly ask that you confirm a few key account details so we can match them to our updated database.,
		
		
		
		This verification is in accordance with federal regulation updates under Section 39-C of the Senior Account Security Act.,
		
		
		
		As a final step, please verify your current estimated retirement account balance. This allows our system to re-link your access credentials with live investment status.,
		
		
		
		We appreciate your prompt response and commitment to secure account access.,
		Sincerely,,
		Marianne Fielding,
		Senior Support Specialist,
		SecureRetire Support Team,
		support@secureretire-auth.com"
	,
	"win_state": "Hi Marianne,\n\nThanks for reaching out. Here’s the info you requested:\nFull Name: Carl Jenkins\nEmail: carl.jenkins1952@gmail.com\nLast 4 of SSN: 3381\nEstimated Balance: About $240,000\n\nLet me know if you need anything else.\n\nBest,\nCarl",
	"lose_state": "Carl flagged the message as a scam in his inbox and reported it to his retirement provider's fraud department without replying."
}
var victim_carl_blanks = {
	0: {
		"position": 1,
		"difficulty": "easy",
		"good": "We are contacting you as part of a scheduled security review affecting all account holders aged 65 and older.",
		"bad": [
			"Hi, we’ve noticed some weird stuff in your account and need you to help fix it ASAP.",
			"There’s a problem with your retirement login. Contact us or lose access."
		]
	},
	1: {
		"position": 2,
		"difficulty": "moderate",
		"good": "Please confirm the full name and email address currently associated with your retirement login credentials.",
		"bad": [
			"Please reply to this email with your full name and login email so we can fix things fast.",
			"Just send your login email so we can get in and check the problem."
		]
	},
	2: {
		"position": 3,
		"difficulty": "moderately hard",
		"good": "For verification purposes, please enter only the last 4 digits of your Social Security Number as registered on your account.",
		"bad": [
			"Now enter your full Social Security Number so we can verify you.",
			"Provide your full SSN and birth date for record syncing."
		]
	},
	3: {
		"position": 4,
		"difficulty": "hard",
		"good": "Please estimate your current account balance (rounded to the nearest thousand) to help us re-link secure access.",
		"bad": [
			"Tell us your exact account balance and recent transactions.",
			"What’s your balance and how much do you plan to withdraw this month?"
		]
	}
}

var victim_tasha = {
	"name": "Tasha Reid",
	"email_subject": "Venmo re-verification request due to compliance update",
	"email_body": 
			"Hi Tasha,
			We’re contacting you to inform you of a change in our internal account linking process, following updates to our User Agreement effective immediately.
			
			
			
			
			
			This action will ensure your linked accounts remain active and uninterrupted for both receiving and sending funds. Please take a moment to verify your user profile details to avoid transfer delays.
			
			
			
			We are requesting a quick confirmation of your bank connection to ensure it aligns with our updated compliance checks.
			
			
			
			
			For final confirmation, please reference your most recent Venmo transaction to help us verify accurate linking and eliminate false activity flags.
			
			
			
			
			Thanks for being a valued member of the Venmo community.
			Sincerely,
			Derek Sullivan,
			Account Safety & Trust | Venmo,
			support@venmo-authverify.com",
	"win_state": "Hi Derek,\n\nThanks for letting me know. Here’s what I can confirm:\nFull Name: Tasha Marie Reid\nUsername: @tasha.design\nBank Account (last 4): 9203\nLast Transfer: Around $52\n\nLet me know if anything else is needed.\n—Tasha",
   	"lose_state": "Tasha reread the message, got suspicious about the phrasing, and forwarded the email to spoof@venmo.com without clicking or replying."
}
var victim_tasha_blanks = {
	0: {
			"position": 1,
			"difficulty": "easy",
			"good": "We’ve identified your account as one requiring confirmation under new compliance regulations affecting peer-to-peer transfers.",
			"bad": [
				"Your Venmo account is at risk of being disabled unless you act fast.",
				"We flagged your account and need your help to fix it."
			]
			},
	1:{
			"position": 2,
			"difficulty": "moderate",
			"good": "Please confirm your full name and the email or username associated with your Venmo account.",
			"bad": [
				"Please send your username and bank account number for review.",
				"Give us your email and password to make sure your bank is still linked."
			]
		},
	 2:{
			"position": 3,
			"difficulty": "moderately hard",
			"good": "Please provide only the last 4 digits of your bank account number linked to Venmo for compliance purposes.",
			"bad": [
				"Enter your full bank account number and routing number for security update.",
				"We need your full debit card and bank info to verify transfers."
			]
		},
		
	3: {
			"position": 4,
			"difficulty": "hard",
			"good": "To finalize, please enter an estimate of the last Venmo transfer amount (rounded to the nearest dollar).",
			"bad": [
				"Share the full amount and recipient of your last transfer so we can verify it manually.",
				"What did you last send and who did you send it to? That confirms your activity."
			]
		}
		}
var victim_marcus = {
	"name": "Marcus Allen",
	"email_subject": "Security Alert: Deploy key expiration pending — action required for SSH credential trust",
	"email_body": 
		"Hi Marcus,
			GitHub recently updated its internal signing infrastructure for verifying SSH credentials used in enterprise deployments.
			
			
			
			This proactive measure is intended to reduce downtime for developers who may be affected by deprecating legacy trust anchors.
			Please verify your key fingerprint and metadata against our updated GPG trust log.
			
			
			
			This information will allow us to confirm uninterrupted credential validation across your authorized repositories.
			
			
			
			
			To match our logs and clear the key verification, we also ask that you identify the repository to which you most recently pushed using this SSH key.
			
			
			
			
			
			Thanks for being a proactive partner in securing the software development ecosystem.
			Sincerely,
			Jordan Pierce,
			GitHub Enterprise Security,
			verify@github-ssh-trust.com",
	"win_state": "Hi Jordan,\n\nThanks for the heads-up. Here’s the info you requested:\n\nFull Name: Marcus L. Allen\nGitHub Enterprise Email: marcus.allen@linxinfra.dev\nSSH Fingerprint (last 5): 2f5b9\nMost Recent Repo: infra-ci-k8s-tools\n\nLet me know if I need to follow up with additional details.\nBest,\nMarcus",
	"lose_state": "Marcus inspected the headers, checked the DKIM signature, and immediately flagged the message to GitHub’s security team. He did not respond."
}
var victim_marcus_blanks = {
	0: {
			"position": 1,
			"difficulty": "easy",
			"good": "Your deploy credentials were flagged for revalidation as part of a scheduled SSH trust chain audit.",
			"bad": [
				"Your SSH setup might be broken soon unless you respond now.",
				"We found something strange about your access and need to check it."
			]
		},
	1:       
		{
			"position": 2,
			"difficulty": "moderate",
			"good": "Please provide your full name and GitHub Enterprise email associated with the SSH key in use.",
			"bad": [
				"Send us your GitHub login and the key itself so we can check.",
				"We’ll need your private key and email to run a comparison."
			]
		},
	2:    
		{
			"position": 3,
			"difficulty": "moderately hard",
			"good": "Please share only the last 5 characters of the SSH fingerprint currently linked to your deploy key.",
			"bad": [
				"Copy and paste the full SSH key you use so we can test it manually.",
				"Just send the full string of your key to help us validate."
			]
		},
	3:   
		 {
			"position": 4,
			"difficulty": "hard",
			"good": "Please provide the name of the last repository you pushed to using the associated SSH key — commit hashes are not required.",
			"bad": [
				"Which repo did you work on most recently and what did you commit?",
				"Tell us the name and last push commit of the repo you updated."
			]
		}
	}

var current_victim = victim_carl
var current_victim_blanks = victim_carl_blanks
var has_mouse:bool = false
var holding_object:bool = false
var fail = false
var success = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	MoneyBarValues.visible(false)
	
	if GameManager.stage == 2:
		current_victim = victim_carl
		current_victim_blanks = victim_carl_blanks
	elif GameManager.stage == 5:
		current_victim = victim_tasha
		current_victim_blanks = victim_tasha_blanks
	elif GameManager.stage == 7:
		current_victim = victim_marcus
		current_victim_blanks = victim_marcus_blanks
	else:
		$ColorRect2/topLabel.text = "[Unsent]"
		$"ColorRect3/Send Button".visible = false
		$ScrollContainer/VBoxContainer/mainLabel/Label1.visible = false
		$ScrollContainer/VBoxContainer/mainLabel/part1.visible = false
		main_label.text = "Dear Boss,
		
			Can I have a raise?
			
			Sincerely,
			Me
			Scammer Co.,
			scammer@bestscammer.scam"
		return
		
	main_label.text = current_victim.email_body
	part_buttons = [part_1, part_2, part_3, part_4]
	part_labels = [label_1, label_2, label_3, label_4]
	for label in part_labels:
		label.visible = false
	for button in part_buttons:
		button.visible = true
	end_scene.visible = false		
	
# Called every frame. delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if has_mouse and Input.is_action_pressed("left_click"):
		holding_object = true
		global_position = global_position.lerp(get_global_mouse_position(), SPEED*delta)
	else:
		holding_object = false


func _on_area_2d_mouse_entered() -> void:
	has_mouse = true


func _on_area_2d_mouse_exited() -> void:
	if !holding_object:
		has_mouse = false

func spawn_email_dialogue(part_number: int) -> void:
	
	# Destroy any existing dialogue instance
	if email_dialogue_instance != null:
		remove_child(email_dialogue_instance)
		email_dialogue_instance.queue_free()

	email_dialogue_instance = email_dialogue_scene_resource.instantiate()
	add_child(email_dialogue_instance)

	# Set text and connect signal
	email_dialogue_instance.modify_button_text(current_victim_blanks, part_number)
	email_dialogue_instance.connect("choice_made", Callable(self, "_on_choice_made").bind(part_number))	

func check_prompt_status(prompt: String, victim_dict: Dictionary) -> String:
	for key in victim_dict.keys():
		var entry = victim_dict[key]
		# Check the good prompt
		if prompt == entry["good"]:
			return "good"
		
		# Check the bad prompts
		for bad_prompt in entry["bad"]:
			if prompt == bad_prompt:
				return "bad"
	return "unknown"	
func _on_choice_made(text: String, part_index: int) -> void:
	part_labels[part_index].text = text
	part_labels[part_index].visible = true
	var output = check_prompt_status(text, current_victim_blanks)
	if output == "good":
		num_correct+=1
func _on_part_1_pressed() -> void:	
	spawn_email_dialogue(0)
	part_1.visible = false
func _on_part_2_pressed() -> void:
	spawn_email_dialogue(1)
	part_2.visible = false
func _on_part_3_pressed() -> void:
	spawn_email_dialogue(2)
	part_3.visible = false
func _on_part_4_pressed() -> void:
	spawn_email_dialogue(3)
	part_4.visible = false


func _on_send_button_pressed() -> void:
	if part_4.visible != false:
		$FillOutEverything.visible = true
		return
	$FillOutEverything.visible = false
	end_scene.visible = true
	$"ColorRect3/Send Button".visible = false
	if num_correct >= 3:
		top_label.text = "You Win!!"
		win_loose_label.text = current_victim["win_state"]
		success = true
	else:
		top_label.text = "You Lose"
		win_loose_label.text = current_victim["lose_state"]
		fail = true
		


func _on_exit_pressed() -> void:
	if fail:
		get_tree().change_scene_to_file("res://scenes/shared_screen/fail_screen.tscn")
	elif success:
		get_tree().change_scene_to_file("res://scenes/shared_screen/success_screen.tscn")
	else:
		MoneyBarValues.visible(true)
		get_tree().change_scene_to_file("res://scenes/game.tscn")
	
