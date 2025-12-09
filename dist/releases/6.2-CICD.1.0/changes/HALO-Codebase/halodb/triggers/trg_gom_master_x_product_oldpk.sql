-- liquibase formatted sql
-- changeset HALODB:1764329805426 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_master_x_product_oldpk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_master_x_product_oldpk.sql:null:c5be4d5a00300cd9989303993965f4fdef2bc96c:create

create or replace editionable trigger halodb.trg_gom_master_x_product_oldpk before
    insert on halodb.gom_process_master_x_product
    for each row
begin
    if :new.oxp_id is null then
        select
            halo.gom_orgentity_x_product_seq.nextval
        into :new.oxp_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_master_x_product_oldpk enable;

