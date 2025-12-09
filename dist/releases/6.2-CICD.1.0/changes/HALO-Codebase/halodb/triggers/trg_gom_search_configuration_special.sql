-- liquibase formatted sql
-- changeset HALODB:1764329819648 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_search_configuration_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_search_configuration_special.sql:null:4cad81404cb206907382f2fbf78be76fb11fd19c:create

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

