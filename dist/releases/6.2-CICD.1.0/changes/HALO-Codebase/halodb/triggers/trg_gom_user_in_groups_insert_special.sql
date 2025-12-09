-- liquibase formatted sql
-- changeset HALODB:1764329822704 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_user_in_groups_insert_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_user_in_groups_insert_special.sql:null:26f25c622d119a0ca1617ab80c5ed33ab96594e5:create

create or replace editionable trigger halodb.trg_gom_user_in_groups_insert_special before
    insert on halodb.gom_users_in_groups
    for each row
begin
    :new.users_in_groups_user_id := upper(:new.users_in_groups_user_id);
end;
/

alter trigger halodb.trg_gom_user_in_groups_insert_special enable;

