create or replace editionable trigger halodb.trg_gmdn_term_last_modified before
    insert or update on halodb.gmdn_term
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gmdn_term_last_modified enable;


-- sqlcl_snapshot {"hash":"d5d89a8856bd895190fc68685708de58e44c3433","type":"TRIGGER","name":"TRG_GMDN_TERM_LAST_MODIFIED","schemaName":"HALODB","sxml":""}