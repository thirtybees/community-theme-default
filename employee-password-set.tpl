{capture name=path}<a href="{$link->getPageLink('index', true)|escape:'html':'UTF-8'}" title="{l s='Home'}">{l s='Home'}</a><span class="navigation-pipe">{$navigationPipe}</span>{l s='Set employee password'}{/capture}
<div class="box">
  <h1 class="page-subheading">{l s='Set employee password'}</h1>

  {include file="$tpl_dir./errors.tpl"}
  {if isset($confirmation) && $confirmation == 1}
    <div class="alert alert-success">{l s='Your employee account password has been updated. You can now return to your usual employee sign-in page.'}</div>
  {elseif isset($employee_password_reset_available) && $employee_password_reset_available}
    <p>{l s='Choose a new password for the employee account associated with [1]%s[/1].' sprintf=[$employee->email] tags=['<b>']}</p>
    <form action="{$link->getPageLink('employee-password', true)|escape:'html':'UTF-8'}" method="post">
      <fieldset>
        <input type="hidden" name="username" value="{$employee->email|escape:'html':'UTF-8'}" />
        <input type="hidden" name="token" value="{$employee_password_reset_token|escape:'html':'UTF-8'}" />
        <input type="hidden" name="id_employee" value="{$employee->id|intval}" />
        <div class="form-group">
          <label for="employee_password">{l s='New password'}</label>
          <input class="form-control" type="password" id="employee_password" name="password" autocomplete="new-password" required>
        </div>
        <div class="form-group">
          <label for="employee_confirm_password">{l s='Confirm new password'}</label>
          <input class="form-control" type="password" id="employee_confirm_password" name="confirm_password" autocomplete="new-password" required>
        </div>
        <div class="submit">
          <button type="submit" class="btn btn-lg btn-success"><span>{l s='Set password'} <i class="icon icon-chevron-right"></i></span></button>
        </div>
      </fieldset>
    </form>
  {/if}
</div>

<nav>
  <ul class="pager">
    <li class="previous">
      <a href="{$link->getPageLink('index', true)|escape:'html':'UTF-8'}" title="{l s='Back to shop'}">
        {if $isRtl}&rarr;{else}&larr;{/if} {l s='Back to shop'}
      </a>
    </li>
  </ul>
</nav>
