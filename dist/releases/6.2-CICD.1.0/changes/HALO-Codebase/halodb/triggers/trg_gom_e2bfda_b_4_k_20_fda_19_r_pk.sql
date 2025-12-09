-- liquibase formatted sql
-- changeset HALODB:1764329750800 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2bfda_b_4_k_20_fda_19_r_pk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2bfda_b_4_k_20_fda_19_r_pk.sql:null:a3b0ccf1891ba358d107f2cd91f8122842038b2f:create

create or replace editionable trigger halodb.trg_gom_e2bfda_b_4_k_20_fda_19_r_pk before
    insert on halodb.gom_e2bfda_b_4_k_20_fda_19_r
    for each row
begin
    if :new.id is null then
        :new.id := halo.gom_e2bfda_b_4_k_20_fda_19_r_seq.nextval;
    end if;
end;
/

alter trigger halodb.trg_gom_e2bfda_b_4_k_20_fda_19_r_pk enable;

