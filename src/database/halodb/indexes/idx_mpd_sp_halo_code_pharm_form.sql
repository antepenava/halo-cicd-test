create index halodb.idx_mpd_sp_halo_code_pharm_form on
    halodb.mpd_sp (
        halo_code_pharm_form
    );


-- sqlcl_snapshot {"hash":"b81b8ada7a8f0026131a961fcdaddac4eb0aab36","type":"INDEX","name":"IDX_MPD_SP_HALO_CODE_PHARM_FORM","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SP_HALO_CODE_PHARM_FORM</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE_PHARM_FORM</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}