run:
	@odin run .

build:
	@odin build . -out:./builds/py-question

test:
	@odin test . 