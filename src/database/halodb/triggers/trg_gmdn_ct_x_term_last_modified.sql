create or replace editionable trigger halodb.trg_gmdn_ct_x_term_last_modified before
    insert or update on halodb.gmdn_ct_x_term
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gmdn_ct_x_term_last_modified enable;


-- sqlcl_snapshot {"hash":"4cfc068dbb196885e968462edad0188cf0318c74","type":"TRIGGER","name":"TRG_GMDN_CT_X_TERM_LAST_MODIFIED","schemaName":"HALODB","sxml":""}