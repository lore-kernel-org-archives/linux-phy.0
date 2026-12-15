Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E82C606A31F
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 18:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XCdUlgpJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lfFABHdq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TxHn9a4l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6ZG9xFntpRZf8ss+dodSn1Sd8ZRrIye7mTbJqTWIA5U=; b=XCdUlgpJnKt0nls2E5837K5MXc
	jEHW8nMzyMPReoGmDhEMIFOzJSbSJYihWP+VXlBCBeij0EPtHnYef9ChZVwH9LPvG/QSbL7LCzySJ
	c23d9qYLsKoJQC/c/9McUn1CrVZef87wexhRMiDRzRyi4xicZxKMSoCo7NRW2P4rVi8BJbuQDRDvN
	XKU6DHPKV0eRiQVOJqxOcB3V1W1HQNS2W/tz9KiaLreyqnsVeTLzX+rPEfCVUdMLtj+QBZ3dZaMhQ
	jehVmMZUbj4jEvnOyA2k1OulKp0h9L847IOqt+L3qT/5sgEDd3GU/O8U5nnngeTxHMKEy4xeasqdw
	NwQ/zDfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXTQ-0000000BOSN-1fcJ;
	Tue, 15 Dec 2026 18:42:04 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXTN-0000000BORx-0H4e
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 18:42:02 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGw8ps888883
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 18:42:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=bfXF1xB/02EqIfXeMiuhHBxZ
	6oNng22pi+FALHzePyQ=; b=lfFABHdqobdXeXmzsRd6/NpFOEP4TLdlqOwcoAZK
	qCRrT0PdxMq1sQcRdHpN9v2uIoqBqY1qHV7+JURHJaMV8G40V7XhZXeVsKcX7DYB
	H730SzIoTeIcy+C3906wbEIOqUqINylWhs5ee5ff1vxKYnBZzj+ut7MptXKYTo1G
	YioPyv34bFsQp1qwmAjNjqwdoFlaX5TNDUFnVNrdgqOMxqBH/vK09OzlzSDPQOT1
	62y8jxR1G3Fs9SppRkSsme9ReaEZ7dJKJ2YV2rhMJ9cM1cjelN8o8Uy1SMzi0pBz
	+kiGOlLa7FcHvNltzIkKciN0eV8LtrzN07kbTXKaXTkkeA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m48nt5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 18:42:00 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e6eed6e76so26214421cf.1
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 10:42:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360119; x=1797964919; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bfXF1xB/02EqIfXeMiuhHBxZ6oNng22pi+FALHzePyQ=;
        b=TxHn9a4lntRLGdism1StgErCIXjZgeCyDVCFkP6aPRaV3xD/YyyV9ouiA/hJp7QU5P
         KjEO0GwoMbzJTV6MvCCvmkRC/7fWUru7mRaZi/kwa63RLwY39dQqwftsUUwJtYgQKLEi
         Oxx+2R/Tb2X0lGr6pnTV1T3Jd4t26XGoBDFwBmbUND5EGU7Lts/DOpFPevxhxn42NoWG
         c9si5mxq+31eS8LxDn+Z1PtFOM87s+uWScGBaD21OzcbrCnZRHeB24T9OmrXl1nRR33F
         xVmjMimucUwqkjTYGBKa4T6AeWLhP+6DYFobKXMnfNUwkSQ5fHVoPGD+LY3YrSQHyoMP
         ikZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360119; x=1797964919;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bfXF1xB/02EqIfXeMiuhHBxZ6oNng22pi+FALHzePyQ=;
        b=ktpGbCfItwhqzfKCMPfcFB/gbVm5fZLLOHr9G4xjLKEAJHQYNBAkKTy7znhyeSeALC
         zNGdH0BBM0Uy029uT4dQhhqw8UCner7tKZkJv/6dYvrEhZkKnqairEBzFy6vRxrb1Zm9
         D6iPlscg0XT3x2AqouGUDMNsvmlaBUBrxyqHuyPD9+uHGd4l2wpstN3txSoa8T0K4g/r
         Mc0nudeTzCruEWEfsTabe/zKGSZWBB3cDZsHB8GLoo9FOfEEUjUG0vYAO8UhyEZr54VU
         77OHNgO52A4mj85fMqO8MDj03F5/V8m84lM39IYlAGkdpoR1531ERm7vj9wVa9jAjToe
         3fFg==
X-Forwarded-Encrypted: i=1; AL+hErHjdZjo+axKtInrhcnax9rF3CyaTp1At0Me0x8bNAl6YWygcEn1GJNGr2k1QTXWHBVjZlHjifBTuV4=@lists.infradead.org
X-Gm-Message-State: AB4q+uE2SsOSSJwudxfhws55JZG1KUYRHA2iO62yby7JaymjvdmY9090
	kf1hPetHNJOqWIjR+6CgC5gYh1MAaF8s0NsKW/rOFhyySw8YgWHlX1lNXc3sgREda9Mue/yNj3i
	B6aEm5ra7EH1ooGXaCXQbgL3i0LhyMsUrB0dvMPWn2DUzBwqGZwDMqz0qOVP71luKl15F
X-Gm-Gg: AZFdTZderiC7fYV/qaVgHHF81wl1Mf2NNo+0D9H7AYok2Gochaq0GMyVf5z/kx7LS+l
	iIr1LDZv9DeW5qD4I2m6Vp6MCFUZ4+mTln6jX4GthamkfgoxmdDCyU9cpdGqydeYyH0Re8OUhck
	OezSHHUbiwwqQPCxMzU8lm9X0ztaCTcIa6bJjY3rogxuZ40INZR1dWZBAzAWt5TijgTov7MqoZy
	CoEm2ahEsUegqNwFrAVoGodT6W5jTeDjmhSIK43Q15HRLNshFFCNXdfy7eO9vbL9RE/O7Sts59p
	/8oKuFVk2LIqHEfovq9gcQIIL3VgXAu7KVRMIgQ0xCgV1dJwUjrGRPIdjEwUHsdc+rvHIh4ViLx
	32gKYdpaE6imFPgWEA10359fk+7DLf+fOyypWy86nkaXejHOtKJDlbH9JjOA+AKbIoWUf/V95kV
	nWL7GZlJJvTJnMrMp3aIP4ErL+oskYRM14L1bsmu9oHxt/zIsS3RhB/S7KsWRMZwroDsl9AoyZ
X-Received: by 2002:a05:622b:183:b0:55c:5ebd:881e with SMTP id d75a77b69052e-5603dd8d500mr3080211cf.21.1797360118476;
        Tue, 15 Dec 2026 10:41:58 -0800 (PST)
X-Received: by 2002:a05:622b:183:b0:55c:5ebd:881e with SMTP id d75a77b69052e-5603dd8d500mr3079591cf.21.1797360117368;
        Tue, 15 Dec 2026 10:41:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm640091e87.78.2026.12.15.10.41.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:41:56 -0800 (PST)
Date: Tue, 15 Dec 2026 20:41:54 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Xu Yang <xu.yang_2@nxp.com>, Peng Fan <peng.fan@nxp.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Peter Chen <peter.chen@kernel.org>,
        Pavankumar Kondeti <quic_pkondeti@quicinc.com>,
        Stephen Boyd <stephen.boyd@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, Greg Kroah-Hartman <gregkh@suse.de>,
        Peter Chen <peter.chen@nxp.com>
Subject: Re: [PATCH 06/10] usb: chipidea: msm: keep the glue device
 runtime-active
Message-ID: <7wrms5nfqbelrtldn2gl4gpuwymqbjhsffqaauzjocudks5l45@kakews54knbk>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-6-e5f93ea76ffa@oss.qualcomm.com>
 <c72378dd-edde-49c9-833f-d107f6573989@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <c72378dd-edde-49c9-833f-d107f6573989@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX+C3OoYUBLe5F
 O2YaAMLZHBcnblQODxbeaOmRpsliParfEF1qszYy5CIFaLgbpKAeBnC3m3QxwWYdsXMDEC2JvJh
 NPt5TZMcF8htr4Zi0BkilhAdhOozdmg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXygJ4VnUuuBSG
 dNA+Ti/bdUYfCD851hGkpHnQdnZqYVl8M2j9LeJ5EStaqT8qD7PnoiyZ6ZVnHJRewocG+GLLHNi
 gYqvdS0QwLOT/u3wKK5cpbyx1cQHTqHMdzjVA99TTgC7R1AS43IWnuU7kwduv9WWCGDGOIdzMJK
 Q5wAFSJO91DlpHoL/ntWmeyxt7CpQY5H4xKEu3SW57ht/XLgmhiA/HsPbEu7Fx4TDWkgh8RmhN/
 AuQN64QvWDFGQlTsF5mW7mRFd7IC6mpVTe8iE/1dhw5vXlZP+Ra37yM96ziJFL5FKmRHtBKW7/s
 Y/kLl+yeZGFbeeFWKTvaDr1ey6RUZbZgpzI3CV9BemRvmlkKoQdMsKogiWKOQ15a4QQOUTdgD18
 9RrP0DzLWeVh9zVgZ1zF0BJgI7pHJaHkFtNEJAVX+9xE8ip473HNeYXliMMTbAjD9f80TO3zwfm
 EifUX9B6U2Qn1vbXoWw==
X-Proofpoint-ORIG-GUID: t9p58SRf7DEJ1DQBg3ZA_PSFRjMejVRS
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b2189f8 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=JfrnYn6hAAAA:8
 a=EUspDBNiAAAA:8 a=hdWFvRFsCkmbXaADS14A:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-GUID: t9p58SRf7DEJ1DQBg3ZA_PSFRjMejVRS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_104201_128119_C1F58228 
X-CRM114-Status: GOOD (  24.03  )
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Aug 18, 2026 at 12:02:14PM +0200, Konrad Dybcio wrote:
> On 8/10/26 5:42 PM, Dmitry Baryshkov wrote:
> > The msm chipidea glue enables runtime PM with pm_runtime_no_callbacks()
> > and nothing pinning it active. Right after a successful probe the
> > driver core's pm_request_idle() runtime-suspends the glue (the ci core
> > child has runtime PM disabled, so it does not hold its parent), and
> > when the glue sits in a power domain - the HSIC instances live in the
> > USB_HS_HSIC GDSC on msm8974 - genpd then powers the domain off
> > underneath the running controller. The EHCI register file reads back
> > zeroes, an onboard hub's connect is never seen, and subsequent bus
> > accesses into the unpowered block wedge the interconnect, eventually
> > taking the whole SoC down.
> > 
> > Pin the glue runtime-active so the domain stays powered for the
> > lifetime of the controller. Proper low-power handling can later be
> > built on the child's runtime PM together with the HSIC wakeup
> > interrupt.
> > 
> > Fixes: 2d0cdcc5a0e4 ("USB: gadget: Implement runtime PM for MSM bus glue driver")
> > Assisted-by: Claude:claude-fable-5
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> FWIW downstream seems to implement "real" runpm, so perhaps your
> agent can have some fun with that

Yes, and it's a separate piece of work. It needs low-power handling for
the PHYs, the HSIC wakeup interrupt and restoring the controller after
the GDSC is turned off, for both the OTG and the HSIC instances. v2
keeps the usage count and the commit message explains why; runtime PM
will come as a separate series.

> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> Konrad
> 
> -- 
> linux-phy mailing list
> linux-phy@lists.infradead.org
> https://lists.infradead.org/mailman/listinfo/linux-phy

-- 
With best wishes
Dmitry

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
