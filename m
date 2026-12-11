Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA2E606A325
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 13:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eYDnlBGp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JiMVA3ub;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U43Lieq2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nD+qHPydPmZetX7tLd83k02/VZe9pIKY+Xpl8LOxBF8=; b=eYDnlBGpq7Lmr4iF9ikeuIqZ7+
	tcn0HuXy3wc1rPHZURcIvAM/Okm6nngNU2c1tovadp9i5Z2c+/XAKC1gKUEKyfIHeeVMckijMgDnX
	fc4BiPsXKEOHmm+9ELgckk9t5qp6tQOmieoqpkW8qVRo7I+WDtMLGg1wSt7YqevIFXPSvHc/cilxf
	4H3guQqqBt2De03ru1ELaD8asDkn5OhX7GaBdvRkV8jVVvVy1esdmT/8O36s7SG9ydpxjPFqM1HNC
	P609FJmTSDMuChtCF5jK4xU/LF2UuBlG/u9YL0jKamUZnouoS01Hoo85JP67wvqGbIfrd4KSkWBpb
	3r1ysiWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0FH-00000000l6d-1Zdv;
	Fri, 11 Dec 2026 13:01:07 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0FE-00000000l5q-4Azh
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 13:01:06 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pDHK2380360
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 13:01:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=E76nSlUkZYoK3Ur2VqxRaVj7
	e3ZVa6mmyii7fBajMGM=; b=JiMVA3ubqTf9TxcOzFcZoFTtDsAtsndfvODYTXoo
	jRHLvUHRTHQEHenEGdKGjnRYeuPWD696ruVv3RKrz/9OMKorbp0N7vgqzFGKuyfB
	7IcvVA0Ib/ZUDPzETt6wFWMHLhjS385nWXHnLVByyjLszSjQhGR8YqFmcyWNBIhC
	0ht+58VwJUM/9riTUdNFoxVdfrAC2/MhKWXrsIaWRMAL87iXD39Oi+YPKqzg/0Ad
	U3q5aa5BslQrgOnfo4FdLxRv0ULYV/wWa5TJ648ka7e3hm33esM3mB9orl3e8r8D
	3VgO13QB1RmDNtKAFszIt45ffOZWR9iFZkfv4n1V3823pw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbaexa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 13:01:04 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d2c49c3d9so13287041cf.3
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 05:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994063; x=1797598863; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E76nSlUkZYoK3Ur2VqxRaVj7e3ZVa6mmyii7fBajMGM=;
        b=U43Lieq23+EqhYtwETaDXmOj8QzfrcHQUgJuuV4n7gQtervxyNzbtlfzhJllik9oqg
         WzH8XxU9sPplUD3cVxdDE6tbLIUGQYO9UD37oPeFMJ3O8BUsXpLgxWwSona3Vh7fSW1u
         R62yjQskE168pXo4F8t5gpRslTFnxT/yOTu4vHKXYrIA1S3ei89hF8+xW6T+dDIP6UR0
         b+jrjkYc8R9LjkJjQlGyIVDsHpjxADzdn/BmylDGZjhJRYAQmcxLscvEZs+IbZdaQUN9
         DU3ERkFg8hIQ6JViTr/zJ9800UE2GfuhsHgXjnS3R9c/1J6foheTLOunTpcD0RHsOjev
         aLXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994063; x=1797598863;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E76nSlUkZYoK3Ur2VqxRaVj7e3ZVa6mmyii7fBajMGM=;
        b=TappGUsvrxGAA2JOlowV/IRV1MD8bwuoyp6AG0VaKpfe/R5QB/VdB5DHqsrFyGZD2l
         HIHhHdOlV9w828Y82buc+mpRi128GwRVpeac8Q2te1cZmxqLEE+wKXt9CBDdi4MF7+Gx
         XU11j5jNNFT6IQSwcNxuefzIWgFP+ysG14C4u9AxajKM2oeV83tM0epQ0HzoruaX9YXX
         wPlvMLe8I8NM3CqXqFC7DLQzKP0jkWYd3tHtkes65fzvZoyeRr7jnOKTwJkpa1OtkOOQ
         6BqxgPHXkqcTajZ6ujO3hVzZ9SFRfIFNK6Ykb+Oah2WRTQWLJS58YNxz3XdSKqcnqtA5
         oiOA==
X-Forwarded-Encrypted: i=1; AL+hErFkQwUJUSFZCRgJvI+7fQpnHiyCw6u/NDjN0iMfHfzkLggx5/pVGODNBpDW++mMM/diB50+QlMcCk4=@lists.infradead.org
X-Gm-Message-State: APuU4Z8/iOR+j3mY1kC36vO8R+X118hJ8zddWQRXbwJg2HgJw3oqkCiv
	28qzlfdEjId+5lntspdBOki9ZnuKXYHst/iAS4RjIl/XHF2LTuGNEhP9sfBYnO9MQs0eUsk3Lin
	mv/x1ViGMmQFMGwed7lu8Rdk6uCZZrhX90NXX6A6cVsb9D4nc29RVRtiLlUrtv9WKaS5c
X-Gm-Gg: AZFdTZe+5MyE3e7/bXHOKNhjFPGfbijybOWbWdwmm3pxh59FM6MbWGvDgRY9j4YKHdA
	B6nLKTxflrbKbFlR8jpoRy/XcQP8FeHxlxM66z+A6n3B7nGTTz4aBk0Cn3yw9I0FXvAp69PrPuL
	pZMijJvY2ZevsPCLmKajGi/+M6f82rtumlPzm9QHAoYnALWAU8/4s+YDeW7/TkOtdALdxsvXbij
	Stc5iw4E+bn5ouKnBPhYd7g85ul2FxM1Q5K3ZRIqGl74uN/7BhuFbRHqTwKKmBgK8JJds/6sn5D
	CTq6aOI9DOXs0owWEPuckj0X+mUmNaXSrQKAtXzPOoJt2qT14UdMq6EE4HBvbWy07pNGhn3rX9e
	0heqmPQhCWgycVtDzxLpdEARIC9qTWYCCdj1cRF2sjlWVXAq47ABTXYfUKS+N8iRWePUh6EBpVw
	==
X-Received: by 2002:a05:622a:40e:b0:536:990d:79a2 with SMTP id d75a77b69052e-55e990b4007mr45670741cf.17.1796994063210;
        Fri, 11 Dec 2026 05:01:03 -0800 (PST)
X-Received: by 2002:a05:622a:40e:b0:536:990d:79a2 with SMTP id d75a77b69052e-55e990b4007mr45669671cf.17.1796994062486;
        Fri, 11 Dec 2026 05:01:02 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm54001105e9.1.2026.12.11.05.01.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:01:01 -0800 (PST)
Date: Fri, 11 Dec 2026 15:01:00 +0200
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
Subject: Re: [PATCH v2 2/9] clk: qcom: gcc-glymur: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
Message-ID: <wnpdr4ciefgwrf4dgfv6wsvyfes7ebksrdjx37u7fdk4phum7c@hw7ync7c57i3>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-2-9d9ef2e48434@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-2-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX2byGQV8AzROV
 T1hcr6U+A7tGsoEKtzew1COB8JZ5qgCT7AWx8cYpb7kybyrC2uw15ouFl/SBwpiuJjj+9w2eIuV
 SWQ+ntbzUZEBgXacCdKMdUXRGIh+cnk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX2r4US3UapaPl
 CT2zzyNElSNv4pwLuG9SKgSGJqxsKGeMI5sLTW9XycMHy7DTYrjbFISSgfrbajHnV7Nk9LRZxl2
 +HA/BvbYAW5j0Joc7dnn6sPWsBM9pEblFKL4XcMuJFL+SMYuBuaoo1/HimljGPK+TPrs2ZJT7sg
 WjWWQDyRv6SrYLsVIGXqtoKQXQRrQrkxvdajPzvuZf99EQWpccZzlyl+BbfnXNHEVYMV0AX4P8E
 JJWQPRDGwXApSjhxv5+2kR/5joj00sbSnmzCx0oUCJCBff4fq6eD4TKU5VAo76YX8bRtTBlpqTC
 +SxDcykhQJtjFyKjLpRVE/1wRV3AOv4rgANOW5wi9hpGgWfjiHknDorjD4yZwlVJs3JxkeD0N+4
 HhEw7Dql57shXkLQ8zQdxB28ZCMajZRe6y/ZGTlJmKv8rQpl8PoISuZkk551u4tqcD8Ab+dEvuQ
 65Ed9DJ14WmhhrUAbFA==
X-Proofpoint-ORIG-GUID: 73N-PWunvorW1dGNCghQxor8VeqdnOC8
X-Proofpoint-GUID: 73N-PWunvorW1dGNCghQxor8VeqdnOC8
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1bf410 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_050105_041273_402132AB 
X-CRM114-Status: UNSURE (   9.74  )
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

On 26-12-08 09:15:53, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases. Also drop
> the PWRSTS_RET_ON flag for USB GDSC's.
> 
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
