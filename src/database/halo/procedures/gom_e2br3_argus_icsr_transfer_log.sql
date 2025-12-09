create or replace procedure halo.gom_e2br3_argus_icsr_transfer_log (
    p_message varchar2,
    p_text    clob
) as
begin
    insert into gom_e2br3_argus_icsr_transfer_log_table (
        error_timestamp,
        message,
        text
    ) values ( current_timestamp,
               p_message,
               p_text );

    commit;
end;
/


-- sqlcl_snapshot {"hash":"c6189cf93629a94aebfc8b1be9d1b174d36dbf02","type":"PROCEDURE","name":"GOM_E2BR3_ARGUS_ICSR_TRANSFER_LOG","schemaName":"HALO","sxml":""}