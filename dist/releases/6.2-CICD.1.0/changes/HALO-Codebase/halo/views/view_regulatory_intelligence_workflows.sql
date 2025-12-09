-- liquibase formatted sql
-- changeset HALO:1764329073248 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_regulatory_intelligence_workflows.sql
-- sqlcl_snapshot src/database/halo/views/view_regulatory_intelligence_workflows.sql:null:e2e47e7edff6c17456ef6857195f4293c931e7ff:create

create or replace force editionable view halo.view_regulatory_intelligence_workflows (
    wf_name,
    wf_id
) as
    select
        wf_name,
        wf_id
    from
        gom_wf
    where
            wf_coreprocess = 6
        and wf_enabled = 1;

