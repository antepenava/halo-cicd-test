-- liquibase formatted sql
-- changeset HALO:1764328966302 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_c_1_10_r.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_c_1_10_r.sql:null:b6ca0ffd188e41f27f3f4deaec7184c0368e9ef8:create

create or replace editionable synonym halo.gom_e2br3_c_1_10_r for halodb.vw_gom_e2br3_c_1_10_r;

