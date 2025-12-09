create or replace package halo.pkg_dim_delta_refresh as
/******************************************************************************
    NAME:       PKG_DIM_DELTA_REFRESH
    PURPOSE:    Proc used to populate delta changes in Aggregate reports dimensions:
                    1) ICSR_REVISION_PER_LINE
                    2) ICSR_EVENT_PRODUCT_LINE
                    3) ICSR_CASE_PER_LINE
                    4) ICSR_SUBMISSION_PER_LINE
                    5) ICSR_ACTIVITIES_PER_LINE
    AUTHOR:     Utkarsh
    Ver         Date        Author      Description
    ---------   ----------  ---------   ------------------------------------
    1.0         2024/10/17  Utkarsh     Created this Package
******************************************************************************/

    procedure proc_aggr_delta_refresh;

end pkg_dim_delta_refresh;
/


-- sqlcl_snapshot {"hash":"fcab0d0ec3969d3bfa3867d0f70f54c45af86f59","type":"PACKAGE_SPEC","name":"PKG_DIM_DELTA_REFRESH","schemaName":"HALO","sxml":""}