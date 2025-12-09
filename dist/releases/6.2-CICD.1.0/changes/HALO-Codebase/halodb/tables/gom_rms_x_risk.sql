-- liquibase formatted sql
-- changeset HALODB:1764329670882 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_rms_x_risk.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_rms_x_risk.sql:null:58f7f207a4179c2f0bd25a29376f1ca3b7e9710e:create

create table halodb.gom_rms_x_risk (
    rxr_id             number default halo.gom_rms_x_risk_seq.nextval not null enable,
    rxr_rmsid          number,
    rxr_riskid         number,
    rms_revision       number default 1 not null enable,
    risk_revision      number default 1 not null enable,
    last_modified_date timestamp(6) default current_timestamp,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

