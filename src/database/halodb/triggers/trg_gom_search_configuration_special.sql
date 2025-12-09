create or replace editionable trigger halodb.trg_gom_search_configuration_special before
    insert or update on halodb.gom_search_configuration
    for each row
begin
    if :new.config_id is null then
        select
            halo.gom_search_configuration_seq.nextval
        into :new.config_id
        from
            sys.dual;

    end if;

    :new.modified := current_timestamp;
end;
/

alter trigger halodb.trg_gom_search_configuration_special enable;


-- sqlcl_snapshot {"hash":"814dd8f6789715d410da8c0d563ab33413d73a0e","type":"TRIGGER","name":"TRG_GOM_SEARCH_CONFIGURATION_SPECIAL","schemaName":"HALODB","sxml":""}