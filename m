Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5864606A324
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 18:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PuXTSAML;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UQtkmr5S;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QCxe3CR/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eV3S+k4LRmQBXw7PJes3LXYWWK3xvP2gqz2r1XcklpE=; b=PuXTSAMLExrkYKf1RlsOJdfhC5
	PNoq89ZS9TU7epv/4OIfkGRt5KfisM3Xv+YvNiZIXRd44npNhujsVQbDSx276GKpq43+Oa7gUbT2G
	l1h1mQqI9Qjiiks000+gSj8+E65JOl4ExmxJBFLloqgy6ywcKGdEhUUtZTzKktKP4Aqo4s5LsUd1e
	zPkkARbVWluxus9R6Eq7JswJO0QrHIoougLyPggI0wAbJsuAbpq9TBFConNCq9WrbqAAE5WYO78XU
	jXDx+U3ojOBIsTms6C4bwWt1VpB1v0WRSZL9qEt+6YYzOStLcV5Cxk1MUI9RzHGKgPKprLSGJCCj/
	t/KJRBlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXQd-0000000BOFh-1Tv3;
	Tue, 15 Dec 2026 18:39:13 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXQa-0000000BOFJ-2HsY
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 18:39:09 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwBG5889063
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 18:39:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=anFSG4edEgGjRlgVuXYWYbCh
	KeeOpfnH/ZSOZibO12s=; b=UQtkmr5S4/fZ2RzoK5KJWz887FpC5E86h1LonzgL
	JGMq4TT9rtJhAd8sQcG78XS/hlrrZKFBxjC8wy7/khHyWycCQ15YBo/W+4Q8WoYo
	Istx5GSrEGKo+bXoHR8Q//N4LIMwopq8275eECzezMwqk1/0KyfFD3+/+ABm1J4L
	T/FOrsh/e9KB2H3wmn3S/QLtR93L4IdgsXTToXe8Cjo9rjISNcJ0GE/ww4YoxKh1
	z9IET5iXvQX8lbOEsvq8sfe6sYfSyeTBJHqZhB+x3Mso7RN/X6hF+7M3J9KjXkRL
	VU7fDKq1UYfpGUGjGd0HXq85mK9dBGl9ItXun0MGPNM+CA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m48nfh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 18:39:08 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-56025714867so14589351cf.2
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 10:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797359947; x=1797964747; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=anFSG4edEgGjRlgVuXYWYbChKeeOpfnH/ZSOZibO12s=;
        b=QCxe3CR/cfJdduIqwVXV2HtTF6186ImuGKCdKy8UbxEQMnMJq4fgetYyj3jClQUTbe
         WZLsw0pmYYA6vuM31pPn7vlhiZIzb6Ii7hV6gm7JRwvbXGNpY0NDnBjh+80vfWJy5bPY
         w1FKrMg8snLezj0p8fhBG8CfLA0JERdmulNZgTy6TLbKZaZ2sCCayC6JDRd4FyfdtFpy
         WPjdBGLb2eVDzJVEaJgd26gG6evxW0SBxvWc+aX9Jva7wwQpvy+rxmPtkL8nFihYiNRZ
         448qpvpeM3mwGpUZjatpJeNHfBVjW2W4XWw19W724k8yIDDxbZvQiX93UWxA8h4C/pR5
         WE5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359947; x=1797964747;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=anFSG4edEgGjRlgVuXYWYbChKeeOpfnH/ZSOZibO12s=;
        b=PBUTSH3Y+6IYnBPYb3JL07ynV9dQLNOoB8GZVODV770pyRKCPPW1e7qxgAdRH8RbZN
         3Ll0Kd7f2Ne7CZBaFQ+H590jGB+8aFlXAS2MFNjBo2XPBKEKIkJ0AqoOATG9ku79JgxV
         W7B2L+BQ3AcTxJMB9c2ljG8wXmhLGExgn30r2HSwC1Asmwfs+fMPtYPu1Unb3B1ytNJP
         YZYrUhemCjVfs1nl40+dK8mWrCITLF+VMQ6dnz1hYk5upQv6KzW/YdGz2wm0ei1SwIWo
         gdlV+dnsqfCfkWOF2YUTQC23YtBXSWDHVMtWYhtyuF4fqr0saJlHLVOXu51G+dxYEafg
         xZLg==
X-Forwarded-Encrypted: i=1; AL+hErHrMVe5KIQbEo1Qgk7T/C8fynyHGAeAbgv06I6xTMt8Wx7mF2rzs48iVCSzuvM9+6z8JeuiHjmm4TE=@lists.infradead.org
X-Gm-Message-State: AB4q+uEC83t5V5XaitO9rqPxi8lE/O7aNr34RsXWaYbYLA84pWph2pLh
	QZ6aPfbC052ExwV30IwtiD1mZfuAtVIVHgtkx4dpoRJ5EmyMZvPxi2M31ulgnuwerFwPXsAd22o
	h6uILMN/NAGKbwnQ0CfsJLMbiwaAen3zYWX3d/ySA7JtFbUstp7cUwEy9Iib6Jc0CV4gQ
X-Gm-Gg: AZFdTZe2SHDQq4RTz6LRWS1ZBomDDg1XYO4mLl/f6+4BK5NJZumbqsNbKt3QlkCjvaj
	4Jg1VdvHfhIHi+txNhRw840yLmNwmb0d0MFD9eoEztD3nULdSHomZf85TkAiVeA28O+XRu8Rhni
	cs2oK9eNh+mjqW/vx46HKWANgIblnZ0/fDxnhwYueBvQf8pxMsTWUNkd6QMG0EPwwj5APac9VaR
	TovS0GjCZdLgO1jFq1MevTW4LT7xQ8WY/8HjY8X1St112P2U2FX8rdt/Kao0sXUJqsU4glyc/JO
	CK4zStNFLH+71VdjE4L8w07fy+Wkay0F/b9gU59XeGJN4XNLETIgANF4CJeUcMB1Mm5z2wzrnnz
	iRAf2f1KBSm1eRlWakTKBbf+kA13fYmgupCicA8m9qAWU2vprhXWEMI6aHzkZw3YA04DiuUmzxv
	36TNHFj/aU/b8b1LkRFWZPe4/gd4vGVDG1dFgww1au4DpeQUdYJPFQUa+oJ7DWE56kuN4u/HgI
X-Received: by 2002:a05:622a:354:b0:560:35c5:8e1f with SMTP id d75a77b69052e-5603dd1f711mr4620791cf.75.1797359946990;
        Tue, 15 Dec 2026 10:39:06 -0800 (PST)
X-Received: by 2002:a05:622a:354:b0:560:35c5:8e1f with SMTP id d75a77b69052e-5603dd1f711mr4620351cf.75.1797359946459;
        Tue, 15 Dec 2026 10:39:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043563csm661144e87.68.2026.12.15.10.39.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:39:05 -0800 (PST)
Date: Tue, 15 Dec 2026 20:39:03 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Peter Chen <peter.chen@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Xu Yang <xu.yang_2@nxp.com>, Peng Fan <peng.fan@nxp.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Pavankumar Kondeti <quic_pkondeti@quicinc.com>,
        Stephen Boyd <stephen.boyd@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, Greg Kroah-Hartman <gregkh@suse.de>,
        Peter Chen <peter.chen@nxp.com>
Subject: Re: [PATCH 07/10] usb: chipidea: msm: do not force the TX FIFO idle
 on HSIC instances
Message-ID: <srrfg64njsblgoypnicf4pfnwghn43jtaklq3memmkf6z3neus@3ffe4r5nxerv>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-7-e5f93ea76ffa@oss.qualcomm.com>
 <aoVRtt186dVs1sG1@hu-petche-lv.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <aoVRtt186dVs1sG1@hu-petche-lv.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX20DLf2l0/C2n
 Sa39JvrgbjvBQddHfxrxSd4DmouZZJDCqo+RXu0lIRfM6INpAHIONHJHL9kiENoOYdTx9RPNUxt
 MEEVtw68EZhVuZ67Hpojt9nCaM3nPtY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX9ED7SgmgOWmL
 TqFDBcQn8OCse9Yh/pEFXgTuIc6xxQmyc4QvDrU8ScuJsJCErFFIqj8z3CAtSuHuq+49zrQow0Q
 FHvBY4DUwOEXmZCxgdjR+ByNtWwvMVCmcyfJcVnX+Rpm+hwHjX4cq68Y2l1cboNh4t0J+aGEqFO
 ocDLccrFo1wrlBl4QwmrqnbJpzv1uAbT8yUbvh0PdmzpIEQ5dHPbLba/ZFgj+BKnrBtHCXhRG2j
 1RCV63hDSme9Co2xYA8CFKFA8uO853GW9NpjYKvn9nSV7YoKlP6ptKMmDplf6J73K0HiaZqbhMx
 ZVAd6zXY252ZNLjH1mUHlvd+dH8744zAkxGB2SebwNKDY3hOSY4thgGp4JHSzWmE/B+hAo4TcJT
 BPCzGek1V7TMAdRhN8+zXrIfKWae4T06DeXCSUtePd0PdtH3Kzfb7DoV9ySdIYnRWJTS+Ka76rU
 O65duu61Ewue4OrJ/yA==
X-Proofpoint-ORIG-GUID: _OAzIh6vfwXjQSyQ6aJeWsHNQ1sO1Oq1
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b21894c cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=htviPIt9NxjZSnaBflIA:9 a=CjuIK1q_8ugA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: _OAzIh6vfwXjQSyQ6aJeWsHNQ1sO1Oq1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_103908_612287_16A61D9A 
X-CRM114-Status: GOOD (  24.26  )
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Aug 18, 2026 at 11:48:22PM -0700, Peter Chen wrote:
> On 26-08-10 18:42:11, Dmitry Baryshkov wrote:
> > The controller reset handler unconditionally clears
> > GENCONFIG[TXFIFO_IDLE_FORCE_DIS] as a workaround for an RX buffer
> > collision issue. The vendor HSIC host driver never applies this
> 
> Why you said "vendor", it is just CI MSM glue driver.

I meant msm-3.4 kernel tree.

> 
> > workaround on the HSIC instances and leaves the bit at its power-on
> > default (set), so clearing it makes the HSIC instance diverge from the
> > known-working configuration.
> > 
> > Skip the workaround for HSIC instances, like the neighbouring
> > GENCONFIG_2 write already does.
> > 
> > Fixes: 47654a162081 ("usb: chipidea: msm: Restore wrapper settings after reset")
> > Assisted-by: Claude:claude-fable-5
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >  drivers/usb/chipidea/ci_hdrc_msm.c | 5 +++--
> >  1 file changed, 3 insertions(+), 2 deletions(-)
> > 
> > diff --git a/drivers/usb/chipidea/ci_hdrc_msm.c b/drivers/usb/chipidea/ci_hdrc_msm.c
> > index 9a9410a814e5..69be194f8e27 100644
> > --- a/drivers/usb/chipidea/ci_hdrc_msm.c
> > +++ b/drivers/usb/chipidea/ci_hdrc_msm.c
> > @@ -108,8 +108,9 @@ static int ci_hdrc_msm_notify_event(struct ci_hdrc *ci, unsigned event)
> >  		hw_write_id_reg(ci, HS_PHY_AHB_MODE, 0xffffffff, 0x8);
> >  
> >  		/* workaround for rx buffer collision issue */
> > -		hw_write_id_reg(ci, HS_PHY_GENCONFIG,
> > -				HS_PHY_TXFIFO_IDLE_FORCE_DIS, 0);
> > +		if (!msm_ci->hsic)
> > +			hw_write_id_reg(ci, HS_PHY_GENCONFIG,
> > +					HS_PHY_TXFIFO_IDLE_FORCE_DIS, 0);
> 
> So, it should be a standalone bug fix?

I'm dropping this for v2.


-- 
With best wishes
Dmitry

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
