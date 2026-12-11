Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84291606A31A
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 13:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wmbKx4Zp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vx0ouXpN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EQHMJ90y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WRuO0XQTx3HbGyz5z1AhiBEWZAFGOLI07UItBJe2L8U=; b=wmbKx4ZpHVwP510nTo/LM60e0W
	RvilLURHnQmuZdRVJyJgy9dfwXU5bgamYmsTEpPK0xh5mavTYVBG0xWyZPnrF+CLgX8jamM/trJJR
	pYIg1cNJgyPuPTuRBQdvJZgpDMq+sIDU0m8zSP8G7HXTDV5M22iFylN/tuuM3d5eDXlpggnAgF2mT
	VgIJJ1eXPbb5LAMRzfVWduzMp35qm+RpzwsZyWUrbzaJhSsKIXTwg/Mvnr+YM7pZeNNyMiBN/8OcZ
	AU4VDeAQi8KMQnA4rUqtARRiURAuy/AF/GYBqNw/7024zDUUmhNs64sYbCltN/lVzToovVnWrbRlV
	aFw2cIRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0F8-00000000l3w-10MS;
	Fri, 11 Dec 2026 13:00:58 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0F5-00000000l3N-1w5s
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 13:00:56 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8ppWL904673
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 13:00:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=7GIy998lxn1YwEZjlOV2KG1i
	U/g6cgfbZdwJso6sJZ0=; b=Vx0ouXpNa01l4Pi01+P/LiqgE3JHKrZC0Dcf3XC7
	zAs6X1cwgHZu+7PGJo2IqspikpXQtaAwC9ZYJWAA4VZlEhIhk0DvOgp5rONT0MPO
	wq0h8vI+7VvUbwlZdB/bvQt2ga+fKfEqjUbcE9oxUxS3zzp38FbyeJBV/i/26IKo
	cluU3RmebG8YXIdMXjbfuMUSCLxhf7LtBBX9HOgO7YdiVSzt3tlE4lrWtTq/4tDG
	yMC+jGN/eqa6sMNcgq1nbAOglV77oOd+/1P+4h0FnN7noY7Mgf6Hynm/ROZs+Z1a
	vY5M+M+xHCccckPogR9ssTzabdVRiez7nSrw15jpLH9MPg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpaff8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 13:00:54 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55daa76673aso23565901cf.3
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 05:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994053; x=1797598853; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7GIy998lxn1YwEZjlOV2KG1iU/g6cgfbZdwJso6sJZ0=;
        b=EQHMJ90ykTmoskB3UoIcwimRrw7oHbmBFyJKGfjRM1+B7vAoIrNT1rVHPXKei7i1gO
         vwov2nexf1orhtsNijYwHc8DZwMgCi04pxabY4QtypaD22IJkG1so9Hj1hYKmKB8TPmo
         8wAq/1Q3M8/ZEfjmCDSY4f0G3VrJvuC1H8UitZSCDEEkJo0dmETrcSl4uL0zk7aUnUs9
         vLK299E2NyOKFQYBLkoB54KvWrVq0wyHKS9bHK1jsmtlEzu9v/SqHdNwOjX9BfWRZoEd
         n9UzbcHHQdNDfDrKeMHqIDuelepAoL14zGcinTtdL+DUY08sLrAwhghpDpPPj16/gOH4
         nlxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994053; x=1797598853;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7GIy998lxn1YwEZjlOV2KG1iU/g6cgfbZdwJso6sJZ0=;
        b=JH9DQyVCGM0iGCT6Fa7DYXffsmBrFLqOr/wuN2HjbuLNZZyGVvd/bpTh+gUn+vIQ3y
         CmkSOaG8CAlacDnmygvA6fShuyJPajyqGtNsgn+aWG6LkaoRV84YcUf5ZA14cGcjZtba
         NR8jZ1i7+EBKnFkQK8k1tC4N9kq+oivepZIKqyLcbp8zyoRxKuJ2N9z1a+IqPzjqn7yN
         Irszas8dP/i9q5bF0GsSkRn1IzRFgJCxc1jGidckd04sFZEKBJcroGJCMWo7qD7GFBo6
         AVmlB6ji9KZOor5tHcVj4xXJndnSy1HcrUPXTW304sdZG8/vRqjWM0mmEaBtTWwzY3Ms
         FQSA==
X-Forwarded-Encrypted: i=1; AL+hErFJDmBaNZByGr3eIS1cv1zNkMMfgI3OB8ccz+EWuiEpHerGPPAnz+tAT93iorpY95BXzZRvv1mA31Y=@lists.infradead.org
X-Gm-Message-State: APuU4Z+4oReV6N+BiK6AjQ9YECVtdvHY18QHrSUoLqYygaxv9yWbBsKV
	c+sWt1OtZ5u9B3VrvVFcWLcVJesU2lLD9uyUvqNREOFIB2sdrKx4CyUvawVxFiu8aXm7KyimM/o
	unV/y5Zb5EX2pXAgEU/PkDIESDndd+MjPWS7d6Z48KP/uVT6752zPvzgSD6HIGgn+IK6r
X-Gm-Gg: AZFdTZc2DcbdlX7hvyUOsoZrFrv4rWe3V/fchmcp0p00JOWDpcPkfZjkXct2gpHitFl
	RPJNO+fki52x02IXPIhdhikG0mB9mOPMRLtE6V0Hrb5gBAOKnPiniWfYCFmdBvRT8dnb//InJFp
	KWmTUGUZI/4pB212X5J19VZNIlUTwBKdUbgV5kVjrHdRjjVDOfkKhz2oytSyNRUPG94AJ45am/z
	fZL12k8sGzXnepdGtygZvn3MQBDbjsxK3+3yS1d0oGXljp0Un99nq+vUvTJzoCWSHuKsg68CUtC
	qsy8JYneEk9Weg9CQmKDZgqHLqOBnqoxpG531f6spBtkTprvb6yQ0W8KldTQOF6WgPJQ2/sVmAa
	pLhe7QgGe+ELRfuI40o6qvVBHskor8k2T0g0SpRTXzc/SdFDLUNw9X6vaabJtPN7tarSJ66AzQA
	==
X-Received: by 2002:ac8:5d02:0:b0:55d:33e2:a351 with SMTP id d75a77b69052e-55e990a641dmr50167751cf.15.1796994053084;
        Fri, 11 Dec 2026 05:00:53 -0800 (PST)
X-Received: by 2002:ac8:5d02:0:b0:55d:33e2:a351 with SMTP id d75a77b69052e-55e990a641dmr50166161cf.15.1796994051929;
        Fri, 11 Dec 2026 05:00:51 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm51702805e9.15.2026.12.11.05.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:00:50 -0800 (PST)
Date: Fri, 11 Dec 2026 15:00:48 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH v2 4/9] clk: qcom: gcc-shikra: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
Message-ID: <6ruqossyt2klynswkai7k6abfx32pwnw35sxud455ltmtpar3l@abr3vzrycpxt>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-4-9d9ef2e48434@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-4-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX5XuJSa3HX/xg
 YGjGocZudSR2YTu1PtAlqtjZEufEonXVKFA1hGyJffBkOKu0xguWv+rbxkmHTNFotRhfAmauReH
 BTJdu0lakVfkOdKdtGpMIfJB4nrEDjA=
X-Proofpoint-GUID: aXX70QXz9vViZSa_1G_qtkU6PwAh92vI
X-Proofpoint-ORIG-GUID: aXX70QXz9vViZSa_1G_qtkU6PwAh92vI
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bf406 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX7aDTjTZfDPGl
 4gYYg8fSeQDgVlRdpGMXK+I7QTxGdeRXfT5QznGHNKs1dx2T+Kkk8Wua7VONcMxjP3ACzz6+rHV
 JKxlTy4bFWbGy30sPkpDIlRFCRf3QcNiJiK3bKcPcNglRjkTrabkiARHVsYQTdtyP0Cr10v7to/
 4ZzlHLlmO6Zolw7S4IW+iD+zxccjXL7k8Lv8yLD52lGb4S+KmWFpQ4qjnmVNJ406uSvfYgPtrY8
 TeykvKv8MCVotQ3sDeNfXPJrAwAGDFm/MynFZg/wN2JGyWTybd4S8ZKXIML4chhYEHrYGxcJsJE
 FXJlnjXkPm2AEKtA7UZpdNCkYYBcPXksvOiromv8SDXtk2rulWC9DNNXPLB8YdrhXEDbexS/VE0
 KydWmveb0hc6M/4tLVm47H3U9XNZaRRe24eM+5FOfMjC+9RV0shxPX4xHrdyNbBRZcm8CdHtqsL
 B/Cu9B6kwr8crHM5bOA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_050055_611618_103D3E53 
X-CRM114-Status: UNSURE (   9.95  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-08 09:15:55, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases.
> 
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
