{function Form status = 'empty'}
  {if $status === 'success'}
    <h1>That's right!</h1>
  {else}
    <h2>City quiz</h2>
    <p>
      In which city is there a billboard that turns air into drinkable water?
    </p>
    <form>
      <textarea {if $status == 'submitting'}disabled{/if} />
      <br />
      <button {if $status == 'empty' || $status == 'submitting' }disabled{/if}>
        Submit
      </button>
      {if $status == 'error'}
        <p className="Error">
          Good guess but a wrong answer. Try again!
        </p>
      {/if}
    </form>
  {/if}
{/function}

{Form status='empty'}