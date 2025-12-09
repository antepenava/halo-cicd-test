create index halodb.idx_mpd_sp_sci_code_org_id on
    halodb.mpd_sp (
        owner_org_id,
        scientific_code
    );


-- sqlcl_snapshot {"hash":"04931b51ac43d5e82f0d004e1a979ef2d0ad5ff8","type":"INDEX","name":"IDX_MPD_SP_SCI_CODE_ORG_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SP_SCI_CODE_ORG_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>OWNER_ORG_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SCIENTIFIC_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}