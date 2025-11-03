import React, { useState, useEffect } from "react";

interface CounterType {
    initialValue: number
};

const Counter = ({initialValue}: CounterType ) => {

    const [counter, setCounter] = useState (initialValue);
    const [history, setHistory] = useState<number[]> ([])

    useEffect(()=>{
        setHistory((prev: any)=> [...prev, counter])
    },[counter])

    useEffect(() => {
        console.log(history)
    },[history])
    

    return (
        <div>
            <h2>{counter}</h2>
            <button onClick={()=>setCounter(counter + 1 )}>Aumentar</button>
            <button onClick={()=>setCounter(counter - 1)}>Restar</button>
            <button onClick={()=>setCounter(initialValue)}>Restear</button>

            <p>Historial</p>

           <ul>
            {history.map((h,i) => (
                <li key={i}>{h}</li>
            ))}
            </ul> 
        </div>
    )
}

export default Counter;