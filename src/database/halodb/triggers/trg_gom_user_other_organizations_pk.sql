create or replace editionable trigger halodb.trg_gom_user_other_organizations_pk before
    insert on halodb.gom_user_other_organizations
    for each row
begin
    if :new.id is null then
        :new.id := halo.gom_user_other_organizations_seq.nextval;
    end if;
end;
/

alter trigger halodb.trg_gom_user_other_organizations_pk enable;


-- sqlcl_snapshot {"hash":"77aca1140046953fbee88f89fe0cde827e9918fe","type":"TRIGGER","name":"TRG_GOM_USER_OTHER_ORGANIZATIONS_PK","schemaName":"HALODB","sxml":""}