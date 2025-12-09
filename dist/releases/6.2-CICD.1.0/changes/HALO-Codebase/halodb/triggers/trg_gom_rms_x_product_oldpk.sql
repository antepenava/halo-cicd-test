-- liquibase formatted sql
-- changeset HALODB:1764329815826 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_rms_x_product_oldpk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_rms_x_product_oldpk.sql:null:b3b72decba8dc735e1c6f8940d378adc15e5aaba:create

create or replace editionable trigger halodb.trg_gom_rms_x_product_oldpk before
    insert on halodb.gom_rms_x_product
    for each row
begin
    if :new.rxp_id is null then
        select
            halo.gom_rms_x_product_seq.nextval
        into :new.rxp_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_rms_x_product_oldpk enable;

