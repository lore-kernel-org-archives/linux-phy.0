Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0489606A326
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 12:33:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PTycwudy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H23YTIR/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fQTeuPRS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=c+6qOT2nhFwyUFfIx2bbfuZRGAl8d+S5Owi6qHN5Icc=; b=PTycwudyaFlQama5FPIJnCjllW
	zgxY6TXc4aad45qpOQnGiX2LMCad/9w64oDVt/9eNPy2JaBG7XG/txdJXZ5l/gZDWJuaObgiJwVNn
	OeDocrIXjTNozKxqJ7f040DucS6F5f9i3CBhR03QL/0dlexyque2bbZMRUS37JKV+h3SvfPN1xhsj
	fJfl3v+7UqatkxAs4oWGKSODEuuDUwMX9womIy89R8Cw3fuMVWCoim3hEunqldrTxAxX9HDkidhkP
	+NV32hgt9KSeP/hG197R9ln6OTDLjJVEtghB6cMG99F5Fam434jVpI6gqFTZLQ19zWobVg+VxQoox
	7YhJa+nA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRiI-0000000AV2V-2jvH;
	Tue, 15 Dec 2026 12:33:02 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRiF-0000000AV0F-2v76
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 12:33:01 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFBWOLP1748613
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 12:32:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+O8fHpVASKETdW7FIUqRngjL
	gFYD6K/LjrtATzwU24g=; b=H23YTIR/AzLel2hHTrmIpVEs9HGo+FPlnJv5cWip
	mg5Xia53RBFGIR23sdYDzhGnATdZT/XB9ThQ/6w+tOTwX81ALtSjzrA0tWls7s7n
	gDArSF6JwlrguP8jY3bWzeI6WuYz8L0oNI/aT/IezKDcpe1LA11DatR0ZElOMk5D
	2q4WkWKejUfTz0nPIExw7CBglQsmAbW8zuJ89lzZaey0QhDxNQGEGUXueCv+eWlC
	CDB17qAzSsNTkXiMkS3GBF8axsbhau7ycapFcGKnXdlkCdow/FrBHwQwSsrODp14
	ImguY1q1XtbDPjE7uamZqVmHebvrkRv6CgKLSIU3Ewnspg==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma1jru-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 12:32:58 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99076c676cbso70709241.3
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 04:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337978; x=1797942778; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+O8fHpVASKETdW7FIUqRngjLgFYD6K/LjrtATzwU24g=;
        b=fQTeuPRSteUzIBr27gZTuyF2lmxN2J71ChP4QaArHrUisFpEM0CBpq1bpyzzfkMAVf
         EGsJ7lMAxIDdrPqswdHiB1/rmrghN9MRIsPer2z3vd5havieJM67coSluNcSgHpN+wpB
         dfPpiR7bBTaN0fynZvt5LMNyzQ6vx1kdGc25QqMG0BuPs1KUEihnNkACxRDhKdXyKwMC
         W1/9uy27JYoHYd4cceBogBJNX5nuZW4evGm9qJrVHwqC2caLsIrrfSz1Bxp95y+0B1f+
         zqfrGwEjjz6rX/OXJd7ZDaUqFJO9BLoXWvagxekbiuLfZej/B5JcAUv1DNAjiMhe5N8O
         EKSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337978; x=1797942778;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+O8fHpVASKETdW7FIUqRngjLgFYD6K/LjrtATzwU24g=;
        b=GHFrvtS7r7KC2uP3lhCGvg9l3x+MKTbiQ5a5OHIppmQrMZzCpQWKU3mcnsTyW0O73n
         bJwqrlrm7Id4s+MdvHOjfTiU5Ho50ePjVoFtmtpibk6dkRrZmzZEu5lgs+uC4au2lOKT
         Wu3VkCh2ccfb9I0tLe6gWogwzLlXS0ReWbq+HjX48eSkWTKDVHghzYUO/ScTgSnRqhK1
         6Z4/9O9sXsVM+BqUNKcQ/Kc8fFMKO0J9zJVhj4x85Y/2CmHMSJhyzbfpGGNzoD0c9DdQ
         rneErD647AjdDcExzHLzySso17klkg0DIarH3f2NgQKGheXHI+lkC2m5bcU2i213fcFf
         ZdXg==
X-Forwarded-Encrypted: i=1; AL+hErEg4kURkNryXC4BNu6tl9IsKFpRlYVHIBf2lxPdeiIXzSRMRqndrziOjPoQWdKAJW8UNJtzo4u+ez8=@lists.infradead.org
X-Gm-Message-State: AB4q+uE0OJlpYAX6iN05uyPYDyAswPipLMj5AsdRn/j7wyiAyuP57vPy
	vGAlbisqKbtBLRqn3vV0I1QQScHWaYj5HDrF1O1W7TEaHgVNUI4z2vG4kT8YGNWX0IYwCjoXDfe
	7BPV82MYGpdZ15eM3E+oIOmnRR2WkVa7npAvKJObUs2rFFxwgZu5MFK0S9ZTY7+TKjpxL
X-Gm-Gg: AZFdTZdDdsIYJ4yz8kQbYjR5MBRDqJAmZ4bfWFW54w7X8iUTN5z3xr6TrbB1/dWuOn5
	kJ6wcgN+tA/dEskajZH7wUGySKyW2XWvu001XVmV8pisiCnMNMhgBLAPceBqEmYBscL/6Sz9UOS
	doLWUqSOKvWteWpg+4bxWe0vIb23RTdbUFlz5B0fML11CPqinVFZ2lCSGdlaVEJn+Vb3AHRQmFt
	BemA5YTlZj0p0qrRCNcQy89w0/7ZAS/f01ikLUzRQ8PeP0uW8ZYCmb0S/XsPnAwbo0OMusOcl0q
	ROBHzna3vGldwrUtR/GyybEsUdR2hJO9xHl/tF/fEyaAosWuh3AB1OpKwRLKBoKGbtj8Tzt0xN1
	+R94TC1UX40/U6MK8Lq8mjvXdYqHwFmVbYDoIEuQGLC21RHof2oKL6kpSZNqPYZjUSt4jwJUT2A
	==
X-Received: by 2002:a05:6102:578c:b0:7cc:95ed:3147 with SMTP id ada2fe7eead31-7db8e181b37mr4454360137.34.1797337977796;
        Tue, 15 Dec 2026 04:32:57 -0800 (PST)
X-Received: by 2002:a05:6102:578c:b0:7cc:95ed:3147 with SMTP id ada2fe7eead31-7db8e181b37mr4454323137.34.1797337977181;
        Tue, 15 Dec 2026 04:32:57 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f5815sm3299426f8f.24.2026.12.15.04.32.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:32:56 -0800 (PST)
Date: Tue, 15 Dec 2026 14:32:54 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-mmc@vger.kernel.org
Subject: Re: [PATCH v2 01/22] soc: qcom: socinfo: Add SoC ID for SM7550
Message-ID: <gknv6okhmi5cxkaghinwfzbqhhp3q4zob6vxjskm23c2qgutpl@3d3zn5uksqau>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-1-05cf157bf454@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-1-05cf157bf454@inferno0230.in>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX9SlivmiPSnP4
 P3ci1riQZnAHrT4n4lyodbz33tLZh43MoSqy0dxH+ZaNndnDBE+hLmdv5I/+tvmUJia2Sctauv7
 8td2G8yt6/x9OG1OUkFUiluxuBcQ6+s=
X-Proofpoint-GUID: uG5rVqvqO6X5iS72gL16jUtznAh1TxY8
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b21337a cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=e_63XvbMukAsnnsCD6UA:9 a=CjuIK1q_8ugA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXzVC6nVGBq9iB
 rLuLSaIotnKr6QtuGK3limU16Gm4U/SaT03hcXA5wE/jB9ZxY7lwdlHqUu+DkCfDW5UjPAP8+42
 KJUz/nFGPy9N5KQ65SjAKZ7/ihikpG3aJ5AtaCIJXZylR/Y/gHXIZ85ln81TbjoaWwnTA2uWI9S
 BHiqg6giQJbi1araryJLkkkRm3JQztMufvo/uW26dpOIxy1U2ZH0z7R4yoOxGBdgWeGRMNeUSG0
 39ou5kKzdRjlcgdLcXPvbPmY4j0nOLD7UybAG75UBoRrXLZsLgN66g9RrDZyoKm+1No6PQkz5Zh
 pmbH2ud5eAdJfur5sk48Fxf5uczFMSezYDVZkHmFRoeiYBrQq/fPsEHlwMNY5htNptpuhSSFPzO
 PpYjHRAuhAYcsc0//CJeMbgdbSBNBN2S8ki6ziL4p+Q5Icy9B38wekrRns+JODJF/NL1Qm603JB
 CYpRp0Bg79vySoEs3fw==
X-Proofpoint-ORIG-GUID: uG5rVqvqO6X5iS72gL16jUtznAh1TxY8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150049
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_043259_852790_3EB49EC2 
X-CRM114-Status: GOOD (  10.88  )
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

On 26-12-14 11:06:19, Aditya Choudhury wrote:
> Add SoC ID for Qualcomm SM7550 which represents the Camano platform.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
