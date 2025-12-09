-- liquibase formatted sql
-- changeset HALO:1764324642982 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_e2br3_f_r_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_e2br3_f_r_seq.sql:null:cf1d46b0f3259d73279de9b0416f71150d4af8d7:create

grant alter on halo.gom_e2br3_f_r_seq to halodb;

grant select on halo.gom_e2br3_f_r_seq to halodb;

-- grant select on halo.gom_e2br3_f_r_seq to insiferoot;

