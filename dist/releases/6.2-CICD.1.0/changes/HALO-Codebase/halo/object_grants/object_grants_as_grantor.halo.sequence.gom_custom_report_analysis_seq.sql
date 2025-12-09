-- liquibase formatted sql
-- changeset HALO:1764246131653 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_custom_report_analysis_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_custom_report_analysis_seq.sql:null:eda3c4eb3de6f3022365bfb060b5d10d8e5081e4:create

grant select on halo.gom_custom_report_analysis_seq to halodb;

