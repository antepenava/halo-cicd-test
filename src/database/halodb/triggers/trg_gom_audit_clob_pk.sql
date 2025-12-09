create or replace editionable trigger halodb.trg_gom_audit_clob_pk before
    insert on halodb.gom_audit_clob
    for each row
begin
    if :new.gom_audit_clob_id is null then
        :new.gom_audit_clob_id := halo.gom_audit_clob_seq.nextval;
    end if;
end;
/

alter trigger halodb.trg_gom_audit_clob_pk enable;


-- sqlcl_snapshot {"hash":"465f2676d96c28275d8b99de790a7a4d0ef34ea6","type":"TRIGGER","name":"TRG_GOM_AUDIT_CLOB_PK","schemaName":"HALODB","sxml":""}