document.addEventListener("DOMContentLoaded",()=>{

  /* Reveal Animation */
  const reveals=document.querySelectorAll(".reveal");

  const observer=new IntersectionObserver(entries=>{
    entries.forEach(entry=>{
      if(entry.isIntersecting){
        entry.target.classList.add("active");
      }
    });
  },{threshold:0.2});

  reveals.forEach(r=>observer.observe(r));

  /* Counter Animation */
  const counters=document.querySelectorAll(".summary-number");

  counters.forEach(counter=>{
    const update=()=>{
      const target=+counter.getAttribute("data-target");
      const current=+counter.innerText;
      const increment=target/100;

      if(current<target){
        counter.innerText=Math.ceil(current+increment);
        setTimeout(update,20);
      }else{
        counter.innerText=target.toLocaleString();
      }
    };
    update();
  });

  /* Bar Chart Animation */
  const bars=document.querySelectorAll(".bar");

  setTimeout(()=>{
    bars.forEach(bar=>{
      bar.style.height=bar.style.getPropertyValue("--height");
    });
  },500);

});