create or replace editionable trigger halodb.trg_gom_orgentities_oldpk before
    insert on halodb.gom_orgentities
    for each row
begin
    if :new.orgentities_id is null then
        select
            halo.gom_process_master_seq.nextval
        into :new.orgentities_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_orgentities_oldpk enable;


-- sqlcl_snapshot {"hash":"b499f49dac8eea8094ffd9e82b745b62e589418a","type":"TRIGGER","name":"TRG_GOM_ORGENTITIES_OLDPK","schemaName":"HALODB","sxml":""}