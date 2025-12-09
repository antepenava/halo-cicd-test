-- liquibase formatted sql
-- changeset HALO:1764328918600 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_safety_topic_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_safety_topic_seq.sql:null:efffa71f77a77929fe13e7b22ce6876fbbfe3a22:create

create sequence halo.gom_safety_topic_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

