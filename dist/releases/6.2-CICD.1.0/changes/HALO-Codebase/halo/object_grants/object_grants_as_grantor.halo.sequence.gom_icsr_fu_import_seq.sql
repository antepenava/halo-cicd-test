-- liquibase formatted sql
-- changeset HALO:1764324643692 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_icsr_fu_import_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_icsr_fu_import_seq.sql:null:076387ab4c1a9209ecde526946951f1ecb3c19e8:create

grant alter on halo.gom_icsr_fu_import_seq to halodb;

grant select on halo.gom_icsr_fu_import_seq to halodb;

-- grant select on halo.gom_icsr_fu_import_seq to insiferoot;

