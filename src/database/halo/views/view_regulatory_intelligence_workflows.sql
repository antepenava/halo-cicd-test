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


-- sqlcl_snapshot {"hash":"e2e47e7edff6c17456ef6857195f4293c931e7ff","type":"VIEW","name":"VIEW_REGULATORY_INTELLIGENCE_WORKFLOWS","schemaName":"HALO","sxml":""}