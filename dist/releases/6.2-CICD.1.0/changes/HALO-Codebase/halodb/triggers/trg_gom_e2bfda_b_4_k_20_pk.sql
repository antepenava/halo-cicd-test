-- liquibase formatted sql
-- changeset HALODB:1764329750949 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2bfda_b_4_k_20_pk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2bfda_b_4_k_20_pk.sql:null:a27279c46838f14107c6d7608ffe4c7da52117d4:create

create or replace editionable trigger halodb.trg_gom_e2bfda_b_4_k_20_pk before
    insert on halodb.gom_e2bfda_b_4_k_20
    for each row
begin
    if :new.id is null then
        :new.id := halo.gom_e2bfda_b_4_k_20_seq.nextval;
    end if;
end;
/

alter trigger halodb.trg_gom_e2bfda_b_4_k_20_pk enable;

