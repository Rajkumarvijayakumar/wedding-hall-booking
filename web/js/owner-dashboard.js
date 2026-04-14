document.addEventListener("DOMContentLoaded",()=>{

  const reveals=document.querySelectorAll(".reveal");

  const observer=new IntersectionObserver(entries=>{
    entries.forEach(entry=>{
      if(entry.isIntersecting){
        entry.target.classList.add("active");
      }
    });
  },{threshold:0.2});

  reveals.forEach(r=>observer.observe(r));

  /* FIXED COUNTER */
  const counters=document.querySelectorAll(".stat-number");

  counters.forEach(counter=>{
    const update=()=>{

      let target = counter.getAttribute("data-target");

      // 🔥 FIX
      if(!target || isNaN(target)){
        target = 0;
      }

      target = Number(target);

      let current = Number(counter.innerText) || 0;
      const increment = target/100;

      if(current < target){
        counter.innerText = Math.ceil(current + increment);
        setTimeout(update,20);
      }else{
        counter.innerText = target.toLocaleString();
      }
    };

    update();
  });

});