-- liquibase formatted sql
-- changeset HALO:1764328913460 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_custom_report_analysis_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_custom_report_analysis_seq.sql:null:283ebea9e1694cbebf87fd8e068fbfd2701dca98:create

create sequence halo.gom_custom_report_analysis_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

