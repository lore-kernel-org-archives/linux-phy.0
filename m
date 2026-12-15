Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F3A1606A693
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 18:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kQP/buxc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L48W2oPL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DtDumsYI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KyYsKz7ySd1nKwH0uG8hUbvq2tRk7nlfWoXq82ZSPb0=; b=kQP/buxcWMtOWAtmzj+00Rz51h
	jiojJxaXzMce5Ah82wQzsdxXlQ/hHEQHw4PmsN94ed1YLHTUR8aJFDCGWFQcDq2N/wbrjJ7+FVU5U
	mg1a6RlmSwA+OYuYe6b8tQnRjapHohkLEwhY3tz4tWn9x2CaoKM21hPg991ed6ebWlB+Z2l9laLsQ
	vgqP9XBxKw9QkCzE5HcLPO97bDQC9pRzT9ZWKXDckA65xUrjDtH/fP6S0fqNmzLsBIzfMUGEge+R2
	7HdSLBGpRSnWbHDR36R+ul02QhYPKCqmf6gB1eQesi6XmbWaCqP8N/H/RWGIht/4LD53i/NFAsZAW
	9liKDA4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXPz-0000000BOCK-0t3n;
	Tue, 15 Dec 2026 18:38:31 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXPw-0000000BOBt-2TFy
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 18:38:30 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwUlD1407164
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 18:38:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=p/9LgqH0tfYtTUiAnP3HAmOR
	x2UqPhGxgjqpYJ2q3tI=; b=L48W2oPLLuO676evOL6/IFNQXdqm780UyHh4TgDa
	ovEcy1ORNi6lnNop6AuPayrJbHcyHXQM46x/yfsE2/wYtozUXok34FLEyLdEDqZ+
	DMY9HCGCipaoNlfPdnAHBhG17YGrWl6SNDekGxabnI2/Pp44shf+6+VZ2EPM8eUS
	S2Jnef7wUGo7N5boXMJ+dOx80Z/okqYyYX8xaQs5+GXjPL2GhOuFxVbrk2FxQesr
	IgGcnIu0bH3kL5tTYzfkzngyFweYjz3kAaoFGNHAjrcckyvdoXsBd614GUxjaz2y
	BvVrL5CmKO2q+zkioiD4wjc35th/B+L0gtbLRWo3VrlW1w==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0bc19-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 18:38:28 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53639e47be2so16135531cf.3
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 10:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797359907; x=1797964707; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p/9LgqH0tfYtTUiAnP3HAmORx2UqPhGxgjqpYJ2q3tI=;
        b=DtDumsYIGjhwMIW+n+TFXg72kCFu60KU/iFpagjfWD7sdyBRZdqT4fvFLp/qJe2rbc
         OjrmAMe1Mazz5otr2ae8myMg7y6oQ6Es08ioAoD3SsXfvdz3AKJXz+h6sSxjY+hT2lF3
         QyYhf3zVn8ZKhs6z1Qn9aL//5O5TJeIUg9hcx4RuvBrCMb8aV3giSP8y79YMMZV7uBwD
         V3OUBO7LBiXdT4S9DxTi8XPQwUTOJ7ZioaxaRU/73M9tdhIq5NFISGNfdGUToi6GZEkO
         ZjNLB5ffM5jj41nvcNoP7TJatLWTY488XwAaSLKmlO9/MtckL+3j2QFBSU13RCfX4KHo
         9fJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359907; x=1797964707;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p/9LgqH0tfYtTUiAnP3HAmORx2UqPhGxgjqpYJ2q3tI=;
        b=0SofDEA9jyHQybgLslw+rWOmm+rMNkQGrUzXY1tCLBaD+4k253JUBPIbpdh4DzPOAx
         Wk2K026qsYDg8+2MSCz6URWcooCHVFBqRVkRSgEpoEqO2ZtrbANaQzFqp0AAKSsIAOEp
         Rfms2z+q1W9fgFKErgz5YJepInxl5Ajq+lZvECFRwfJYfzw1dmI47D3QeU/ZML5MjOU6
         UhvGWXl3Qqa+l7HLJT3vNImczIjDmeCJdTzB982RzxXlO/FOGZtB4NAFLHyV8BBuX297
         8gMWR6w9GQUTPpJjyMz3SNFyi96qI2v8sDmMeOtpb19mKP1GYZ2t9jrf4qaOCIKqLqjc
         viOg==
X-Forwarded-Encrypted: i=1; AL+hErGxFYYikYqXSfrDDYL2oA4PJ9o2GVGtJBk6xuVM5MZA+V31emM3xlH+v9vLWJ8BNOzajJMf7xr3pbM=@lists.infradead.org
X-Gm-Message-State: AB4q+uEQywcbncYOYwuz9j5aIaQcpE1l133OIdswDMb/o+qalhRMXwrO
	h+h9ukat4nzDpy+cb/3dvg9/bkUKiXc3PO/ujcUN+376kB85KfJaPPi8q0tIUG/nb+jhM3BE/te
	qjamBa5xpQ1BSaUR1iaUQhPpc9V4IWxWG3zg6RKrOnM8NRSwOkIZ11atJgywUlKHJ3RrD
X-Gm-Gg: AZFdTZfeKGKRQuLHTV2PwXTIi+F+0h7n68CwWnerytkgLIMYOan7Xu3nerMDnG+n8+o
	AgLgQjM60A7n2uTKhOJWQfF/bLpobTqk7P0D1dF2lq9zYun6+slhitK+2ujjM+cWkMUVpNMn7Lm
	vxE4A1Jtsr71w8k1i+9GNUCiSojJaqJGJFdK3kywWyrWV8aaySHpYXffoPRNeS88zuNB/UK4eNu
	uG0XUu4K3OUWitq6Y59VP4WXngjnRWKbvq1LnvDkCdbzaE0PISrhCAQTocQjCRhejQdjpGB/cBI
	2aBYuYrytAEfoZuQsp18Ns9WIEG4m75NSblEQwBLYKHj9IK4hFcC2NbPGvntYjRK1FBGg6ulOfl
	1Zv/0E+bg3HLtEGc+nb+Mb3j7KPTTpQCQSbOnvsLvt+gyYAwlmZ8LSkQ7qc2wvTacRJFngbJQzo
	UrBHNu9ICCCbs7aTAFIQt1oE31mwWIA4fujCLn4p0WxWOBX9jg2LkNpKhkrAGkhkmcCxGC3H9F
X-Received: by 2002:a05:622a:4d8b:b0:532:9282:ea51 with SMTP id d75a77b69052e-5603dcc2f16mr5612511cf.38.1797359907090;
        Tue, 15 Dec 2026 10:38:27 -0800 (PST)
X-Received: by 2002:a05:622a:4d8b:b0:532:9282:ea51 with SMTP id d75a77b69052e-5603dcc2f16mr5611851cf.38.1797359906546;
        Tue, 15 Dec 2026 10:38:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8daa2e4c3sm6377831fa.29.2026.12.15.10.38.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:38:25 -0800 (PST)
Date: Tue, 15 Dec 2026 20:38:22 +0200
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
Subject: Re: [PATCH 06/10] usb: chipidea: msm: keep the glue device
 runtime-active
Message-ID: <zb2y3vmvfntrsa7smzgsvxvfl62kyly6gjurrgjmvbgtuu4jmh@3prncemtusnx>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-6-e5f93ea76ffa@oss.qualcomm.com>
 <aoVQoYDWZ-w6PUJr@hu-petche-lv.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <aoVQoYDWZ-w6PUJr@hu-petche-lv.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXxwO2RF3kxJJ6
 w8aVqpM+jtFfxVnLmauK+4N3yjARqNjahBtb54J7sfPbtKzGaLn/qQcRFIpEGgHtfeGkHcPw8gK
 FDlfP3HtuL2yR//JqKxKLvTimNL78vyibAW3zilW0pvniVA4v0EfHjHhjaFt6ZcBzULFnHGobR2
 APnVDuuHzvzyaE9iQJIiA9XStc3AdfjvGtEys4gCZ3zV6r1AhwvStxgCE75/6qpkzM1PjL8M3X5
 Wuv9KDeIgfvslTlwN9kDNg+9whvtuhIAaZLTN31mDWgH+76O6HO12WRDvED804yKSwdjn5D7bNF
 vboZwbgQ4DNa21zI2kULd/80+2LHG1fw5jgUWZUinR1QsvTOBtdXdhRQCWNK/EkJxyjNYa09EOI
 5GhdjnRjonEkPxWHXfiPLCNRWaOGBbuv7xX+5cIkuEXxnFNytw5bZxAq+LLLSNC7ksNuOAfrxkY
 K1pH+l+ivxNqSHSwdgQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b218924 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=hdWFvRFsCkmbXaADS14A:9
 a=CjuIK1q_8ugA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX7iHWW78TVNMz
 +a1xmiP7B2gr/Wj6oZonsYMYosp9LLrqKy9sbYGvv9Elcs3PE7f3TnvU8wz/xe8rz3atLr1U7mb
 8LWcHxpz1x0fYNrR7g2wzwChHSveDZs=
X-Proofpoint-ORIG-GUID: ENHXlV4mRUqVnTwyr5Ueg-qRC2BnbzrW
X-Proofpoint-GUID: ENHXlV4mRUqVnTwyr5Ueg-qRC2BnbzrW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_103828_751813_EF046C16 
X-CRM114-Status: GOOD (  21.10  )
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
X-Spam-Status: No, score=-5.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Aug 18, 2026 at 11:43:45PM -0700, Peter Chen wrote:
> On 26-08-10 18:42:10, Dmitry Baryshkov wrote:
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
> 
> If you want runtime-pm support, you may set flag CI_HDRC_SUPPORTS_RUNTIME_PM,
> The USB core (EHCI) would resume the controller (CI core).

I'd prefer to keep the runtime PM as a followup, as it might affect
other Qualcommm devices. I'll just make it hold the runtime PM usage
count.

> 
> > 
> > Pin the glue runtime-active so the domain stays powered for the
> > lifetime of the controller. Proper low-power handling can later be
> > built on the child's runtime PM together with the HSIC wakeup
> > interrupt.
> 
> If you would need HSIC wakeup interrupt, the CI MSM should support
> runtime PM per my understanding.

-- 
With best wishes
Dmitry

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
