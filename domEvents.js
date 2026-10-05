import {EventEmitter} from "node:events";

function createDomElement() {
    const emitter = new EventEmitter();
    return {

        addEventListener(eventName, callback) {
            emitter.on(eventName, callback);
        },

        removeEventListener(eventName, callback) {
            emitter.off(eventName, callback);   
        },

        dispatchEvent(event){
            emitter.emit(event.type)
        },
    };
}
const button  = createDomElement();
button.addEventListener ("click", () => {
    console.log("Button clicked ");
})

function handleClick(event) { 
    console.log('button clicked!');
    console.log('Event Type: ${event.type}');
    console.log('Messages: ${event.detail}');
}

button. dispatchEvent({type: "click"});

button.removeEventListener("click", handleClick);










