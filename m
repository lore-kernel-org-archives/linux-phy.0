Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F8A606A31D
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 20:48:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bx87cbHS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EiZe+1dn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dUV+Pfq9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6Rjzq4FBwDUH282odl+Q1S7rkBr/+lRJf1Wx6IiO17w=; b=Bx87cbHSEfGlMJjbQuhRrAscBW
	PxTVLHXboNWgpVn56bsFV7GyRUJAOFbddDKj7N6MhL5wu7pTIpBne2wfwSSara5a7fN8JXhpfbwET
	ZKNy3WoW7B5A8+c88/Bh0eKZu17BNuhtnh7QkoPSQIZpDuyWUi8r+mcbNTmWAoLY0ghI76W/ntdlI
	ZuW7TjvnszdFgg3ssahYQhnjubh26woC1V84erWIFYpR+HP3mSEx0wHhYUDlUWtt2NXVHr9Pp7uQs
	kl8JqkkvQtRyL9jyJ/OzkthUzPrIg5BOIl9Mn5rbQ/oOlDesg/3mkvI+/bASTm45JJ3oDz5m/uTTm
	Fi5a2UjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafcw-00000007HPv-3kvx;
	Mon, 07 Dec 2026 20:48:02 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafcu-00000007HOw-01GC
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 20:48:02 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVUlJ076406
	for <linux-phy@lists.infradead.org>; Mon, 7 Dec 2026 20:47:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=jg77eeyX6x431M+iQOfMFXyx
	WA4C/dOMeRG3JCkz9yg=; b=EiZe+1dnYRDr5dq1U2y7+YhR5VhgTYKfj3NrDtIO
	wvJj004xx+F/w5VfOeAXZH3Mur4281RdboKiF+ubjIpE6oW6osHegMb6A321uDM2
	jd2Xk80P+AG2HBcuczoxsrG13zIEhnxJG0I8DYqYOhQCbdZ/IjvvYsAY8g2i/01O
	T9uXJFY5hmKuklYcEY6ctoGG16L5NeyGecI7+rcFZh7VNMuOqQrqOTYFbwpAmNJf
	JivAlFof7tthb2rZqKvnrHINI5zjFT6ZA4umfFtb1vxtxRxoTUBYV4XvQ+EETuq9
	W3BDrN77ESR9IMIYftdsPxD0F47VVh58HNKPG1W1dWrL/w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayjm2v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 20:47:58 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-383ec96a7deso190594eec.1
        for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 12:47:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796676477; x=1797281277; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jg77eeyX6x431M+iQOfMFXyxWA4C/dOMeRG3JCkz9yg=;
        b=dUV+Pfq9bg5BK1HqfmW7f6txm3XPXrnSb5brrDY5BCqgCUtTZgfE6fPf3qrjHE3+zh
         6QBhRy93lhNJX73jqDgy2UO0jf24+u1ZlS4r586Oc/gkZt+ahaNmIS4+cJzwwKdhHDMy
         WIu4GKELorx+fZnrtngsKBjvU5AvMf62mL2vYY2qHTmlJmzoxZrhA3DQRgyiAgezJtkB
         Moa8RevTXFk8/p633qXw0ZYhQ5utZ+rDO8NDYjPB9oaeuZjThmy1uvqqPoVxFuMZPiWF
         CJlXPBfUePbbLyZmKhzXMTvY+CPGFxvl4/bdf808FAbAlpQ9Nrss/lpqPdoQRPVmCnjU
         y09A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676477; x=1797281277;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jg77eeyX6x431M+iQOfMFXyxWA4C/dOMeRG3JCkz9yg=;
        b=g4PqQkZ1WguuTLlDFWi3RrOJDykEBT30VL1ZjYynA74v9bnujm59DEYfNoCBuMf08R
         PX2Qu53BK+24DBcVYzOqM48B71yO1jMqlkAPwcDLekw3SfyhW6qnarrC7ql6h79DE9g9
         h8Gt558diHo5lbtaGFYUBr0ct84VEPnC91+JxPFtTklZZ6PsLIND0aYm9Uw3dGw63+YB
         tFISdTj6vMlXKa3l32MRFFIZi1l4g8MnAzXB9AapOzI604lAdMjCRd5roqeTJDbDtZCC
         fDX2+WJ6+NAY2jJyfyZ2fApr87nm8AnQoJpro+bxoXWxj0ur1Fziv2tVcLyyuRLinrbG
         o11g==
X-Forwarded-Encrypted: i=1; AL+hErEjSB/Y4CcmlV/wGIinpmiNpK5fj4IDCLvUZSL9sfdmUGljmmif/8yyziQOYBVOFTTRjX6Ojnk7NAs=@lists.infradead.org
X-Gm-Message-State: AB4q+uFurAfXt86M3U9Gd1nVbYLn/VEmbJuEtj5cJb/eM1e26T7jtS3N
	L/a5LJaaUA345It0fsxTGWwjgutnearpTRX/4SPA3YYHWDcgh+wZXSB1+aGe/jDd0lcuKUmRKP2
	acU7uGJwNjwuorBm7ZCgRlAzJ9f2x5Qu6fpCfvzHk8o+E1YNWrzEnCnIy8c/jnRQcpIza
X-Gm-Gg: AZFdTZee4JZPeOlumnM8xLQkMs5TrNwWI+lJYaH6NQm1YFyliJY5X275ATmxs6c1Taa
	hv0KJLH6kBuGgRWxO5lqviIq4yOk8afuhD7ri1P4QLyRk5BCuksFZ4mHdb8cap6DI+IwmkhTAmw
	ck4NTmMMb5ZTkxymGsAx8KSsr/QIFO6mhzB4aCmC2j0oHvpe8ClzVHBG+NqmBKZucnTcoN5qeTO
	hRuPHYHppuAH/CiUT7UvxAUn0xvSkqpitUCmXl05MFJgk0+TwP6YMPbPU4Dw1t26kI4iRZEXXhR
	d+q7IxWXPazE9V5iIISWwLKi7YAKrBziHxnggQM+PADJ6Xpk9AvrYrCDsreAuDqbWP6dFmyfv3J
	Bzdfbps+TG1EdcMNAjXS8c2nkxyGREYLeziQOcenhpOwet+/g8Vd7o8qiv9Wr4gBPCAedT88pMk
	4dbYuwbU7t/A==
X-Received: by 2002:a05:693c:8801:20b0:389:9468:48c9 with SMTP id 5a478bee46e88-38994684a16mr5003946eec.0.1796676477311;
        Mon, 07 Dec 2026 12:47:57 -0800 (PST)
X-Received: by 2002:a05:693c:8801:20b0:389:9468:48c9 with SMTP id 5a478bee46e88-38994684a16mr5003910eec.0.1796676476723;
        Mon, 07 Dec 2026 12:47:56 -0800 (PST)
Received: from 20e739389ce0 (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm48722579eec.11.2026.12.07.12.47.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:47:56 -0800 (PST)
Date: Mon, 7 Dec 2026 20:47:53 +0000
From: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com,
        abelvesa@kernel.org, yongxing.mou@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, sibi.sankar@oss.qualcomm.com,
        rajendra.nayak@oss.qualcomm.com
Subject: Re: [PATCH] phy: qcom: edp: Fix missing lane drive level programming
 on Glymur
Message-ID: <axcbeXW08DzlBto0@20e739389ce0>
References: <20261109090449.410840-1-gopikrishna.garmidi@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261109090449.410840-1-gopikrishna.garmidi@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3MiBTYWx0ZWRfXyfdSZTyBB9JH
 Lif0mjpm7lDz7V7YV3xQUxU8kAYpyjUHAdxE6uMwedKjPKXL2Vg9KFMlm+Q0lAqwpnSj/Aq2DWO
 drxGbKQWmy4DwwfTPdDSHivwvVua1mze2AWnzlaCf6dHglSmOFP00qBBnHTvoLRhxO5pWwqgea0
 mtlwDERMaZ/uFxb8p3WHxTlc21dCPtE3pkwK2IvgzVve6gSIAYtuSMASNk+XR1FiLNzge9g7eda
 gEcqxxy6O+RZlGRhJ3X229BxNuvV9sPaV7lw7/7zTpyBujMxLajQdc1XhAaP4NV7urZFzN+yvgC
 lhrYFAFsXJ8lc1LlyXfm3Bos8smmE6mXwvFxTi8YTOBZze/PDLYNmuQY6kFD+dD+wotctjL7cqf
 FoH0k7+yDWU+8yiToDUCwQqKxa/Qk0si0zJsIbeIUUGPTMU7C0OSXk3YDS8HPlqWJcf24vMmVav
 aHIzp8KbNmgNyCz4RJg==
X-Proofpoint-GUID: T8LpJv9XyOoxkhjQYPdeGDXESuSvFvh9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3MiBTYWx0ZWRfX+mkNxzBADqhz
 H36sEzbiWK/wvq6NFGC1PM6ftGMGNO+iJBKkUFOyxwsj5ekCNLKkJgjSYlu/tyFYvPo34ox6YuM
 3+Qrj3HIaNsVivMrSoeQ4HcdYl2mOiM=
X-Proofpoint-ORIG-GUID: T8LpJv9XyOoxkhjQYPdeGDXESuSvFvh9
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b171b7e cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=UXZdZcmk9QWyImDsjNAA:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070072
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_124800_158901_D3F194A6 
X-CRM114-Status: GOOD (  25.86  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 09, 2026 at 01:04:49AM -0800, Gopikrishna Garmidi wrote:
> Besides the per-TX TX_DRV_LVL, the Glymur eDP PHY has LN0_DRV_LVL and
> LN1_DRV_LVL registers in its PCS block. The driver never programs them,
> so they stay at their reset value of 0.
> 
> This goes unnoticed at HBR and below, but at HBR2 link training
> completes and the sink then reports a high symbol error count on three
> of the four lanes, leaving the panel blank.
> 
> Initialize both registers as documented in the programming guide and
> update them together with TX_DRV_LVL whenever the voltage swing changes.
> 
> Tested on the Microsoft Surface Laptop 8th Edition 13.8" with 4-lane
> HBR2.
> 

I treated this as review feedback on the eDP PHY series and incorporated
the changes there - no need to queue fixes on yet-to-be-merged patches.

> Fixes: add66a6673bc ("phy: qcom: edp: Add Glymur platform support")
> Assisted-by: LLM
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> ---
> This depends on the Glymur eDP PHY programming sequence series:
> https://lore.kernel.org/linux-arm-msm/20260622-glymur-edp-phy-v1-0-814b45089ac9@oss.qualcomm.com/
> ---
>  drivers/phy/qualcomm/phy-qcom-edp.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
> 
> diff --git a/drivers/phy/qualcomm/phy-qcom-edp.c b/drivers/phy/qualcomm/phy-qcom-edp.c
> index c5d1fa0ae6cb..ca17fd3b3c57 100644
> --- a/drivers/phy/qualcomm/phy-qcom-edp.c
> +++ b/drivers/phy/qualcomm/phy-qcom-edp.c
> @@ -48,6 +48,8 @@
>  #define DP_PHY_LFPS_CYC                         0x00d8
>  #define DP_PHY_AUXLESS_SETUP_CYC                0x00dc
>  #define DP_PHY_AUXLESS_SILENCE_CYC              0x00e0
> +#define DP_PHY_LN0_DRV_LVL                      0x00e4
> +#define DP_PHY_LN1_DRV_LVL                      0x00e8
>  #define DP_PHY_LDO_CFG                          0x00f0
>  
>  #define DP_PHY_STATUS                           0x00e0
> @@ -112,6 +114,7 @@ struct phy_ver_ops {
>  
>  struct qcom_edp_phy_cfg {
>  	bool is_edp;
> +	bool has_ln_drv_lvl;
>  	const u8 *aux_cfg;
>  	const u8 *vco_div_cfg;
>  	const struct qcom_edp_swing_pre_emph_cfg *dp_swing_pre_emph_cfg;
> @@ -464,6 +467,11 @@ static int qcom_edp_set_voltages(struct qcom_edp *edp, const struct phy_configur
>  	writel(swing, edp->tx1 + TXn_TX_DRV_LVL);
>  	writel(emph, edp->tx1 + TXn_TX_EMP_POST1_LVL);
>  
> +	if (edp->cfg->has_ln_drv_lvl) {
> +		writel(swing, edp->edp + DP_PHY_LN0_DRV_LVL);
> +		writel(swing, edp->edp + DP_PHY_LN1_DRV_LVL);
> +	}

I find no evidence that we should still program TXn_TX_DRV_LVL, so I
made this if/else.


You can find v2 here:
https://lore.kernel.org/linux-arm-msm/20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com/

Thanks,
Bjorn

> +
>  	return 0;
>  }
>  
> @@ -620,6 +628,8 @@ static int qcom_edp_configure_pcs_v8(const struct qcom_edp *edp)
>  
>  	writel(edp->is_edp ? 0x03 : 0x00, edp->edp + DP_PHY_LDO_CFG);
>  	writel(0x0f, edp->edp + DP_PHY_CFG_1);
> +	writel(0x12, edp->edp + DP_PHY_LN0_DRV_LVL);
> +	writel(0x12, edp->edp + DP_PHY_LN1_DRV_LVL);
>  	writel(0x00, edp->edp + DP_PHY_AUXLESS_CFG1);
>  	writel(auxless_setup_cyc, edp->edp + DP_PHY_AUXLESS_SETUP_CYC);
>  	writel(auxless_silence_cyc, edp->edp + DP_PHY_AUXLESS_SILENCE_CYC);
> @@ -1377,6 +1387,7 @@ static const struct phy_ver_ops qcom_edp_phy_ops_v8 = {
>  };
>  
>  static struct qcom_edp_phy_cfg glymur_phy_cfg = {
> +	.has_ln_drv_lvl = true,
>  	.aux_cfg = edp_phy_aux_cfg_v8,
>  	.vco_div_cfg = edp_phy_vco_div_cfg_v8,
>  	.dp_swing_pre_emph_cfg = &dp_phy_swing_pre_emph_cfg_v8,
> -- 
> 2.34.1
> 

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
