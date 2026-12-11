Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C2D0606A32D
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 13:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CqQEtOJb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pKKjv3Oe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RDytUbnv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=biGpkc9sReYdBx+olOZSx5p88Kt9LeGClT1w9A5M+EM=; b=CqQEtOJbYDuBz1CuEpOs9k4bcO
	XpcYx4kTJ21IkpEMvv38zpeNagdHzvJtSrhpqnVLahP2cpBk7wOyVXLcrtv4AaVdXmVcjZbiRLby+
	ekgYi1b5SRZXJBw9RY8zo03Ie0Dku0PlOXLUX2ufBcS6ApmoBS8HnQJTb53knGb1Wq0NhGO2Wulyx
	TnIzxwgxYMcTJL+nMmQrAk1v6BK2OvQ+b+lkEK/Cu6Vhg8xaJ1BOtMG+EEktIfsB8ovEBJEt6V+bg
	pNIuixVuMKqwSSZBaUfDC8xIxANjIK+KWnLG4GppZeB4nZ8xbibIzK3VOcVYsZDfv0nYtVJxCSej6
	lzoPOZDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0Eq-00000000l1O-0hSA;
	Fri, 11 Dec 2026 13:00:40 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0En-00000000l0y-2w74
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 13:00:38 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pAVS074111
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 13:00:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=3cKX3qgX2wdbQ4cDdxnSuVYD
	VpiChItdKyzlo2t77So=; b=pKKjv3OeyAULB3v2J2d5TAWhbexnhpgAzwI9/qE3
	06aWWt0Jwr7eUsax0Er+ftXexlkYxt+gW9ollu+G1l4C3TtbYOrsiidmflcGCuWf
	Zxmdmvf3WuzZbQ3c98vdPBQErVUUVgxlskR5x0LvoNBaixwfqiyWes3+3nhWlG3d
	9KgMJAw8zC5IPLoJgZdwSt0BLXSH6UaCB26uC4NC23PxwCfS6a+c3w7a1uZLWjcg
	Vps3uhTsZI/xS4SJAoergx2pNX6GsCi4xZGeGD1qVD0zdBDubTfh4QDQfx+jYCAa
	3onqOa/W7BFsbIBFJKbV3jRIYYQtR00qsmTckfs8JuwCnQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91c0s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 13:00:36 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55c5cbc838aso22127651cf.3
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 05:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994036; x=1797598836; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3cKX3qgX2wdbQ4cDdxnSuVYDVpiChItdKyzlo2t77So=;
        b=RDytUbnvzdtXRtsvzsk3ukphFhFh3ZW+VwnmnraYKq2rEu8zezsZo/4Xw1+rUzlkoc
         dHnj1Gv93XSO6kOE/TyZZuMHMnAK0rAla/cbUmZOTYyqJ9EZoSQ/nDHbHX+omjNJ2YRH
         Nw4M9z9xrBBx+veLC3bX8zQQcGchRU73aR+zBWpnsEeQ4YM0BdsDU4MmRpc1h0ftzwxk
         1MdiA1yAPwN+pQ9pFnQ86zJJcqdqjtpGizdd11Z3NQ4yAttQID2ArIX3E8Xdu2ZnYr9E
         w70KBhNksQ7+1k5mgy08jrmaGyoEre1qVi/rh/WG0L7MFZnoz8LE9U+tS70u9LKe4KwN
         n1SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994036; x=1797598836;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3cKX3qgX2wdbQ4cDdxnSuVYDVpiChItdKyzlo2t77So=;
        b=JY92LfHHm2tw61aaxBguo+QL4cjI0uayYMDTC2De/fCGDOuUkSo7U+lq6sojagaAzL
         OcaLiY+70ADLZc5b7bM2g8KPsIjFbculTjCPvlw4EbUA3ihVcCcVFUKE5ss1e3rrlgfq
         sAANlGgP/0DhTZ94D9cbcjvE6Y1AXfag27qHG3gzb4LI1FafHhmVcoFi1nPd9JYTupWV
         GfO3SOI/5TpPoSq+Rh6MmWry74xMiX9zreAhop0jRcLHCPdIM8EIt0inE2eV+zUDC2AM
         FCIawAK+8/8q2eUzQWXjz/3mH7HFW+7oFTNgArA+vSb7WP4A+5+HWd4/tHACKsD8VJQE
         oWxw==
X-Forwarded-Encrypted: i=1; AL+hErEX8MDL43C8Fs2MKygEANegY8Uslb5hBu3y936v1WLGmA09gXDyM9Inev5mpq89VZta4Za2+UdD198=@lists.infradead.org
X-Gm-Message-State: APuU4Z/rYwAJ5GnLmC07lgNU17lbJWNoZupxgpX0nQClA56Stm704HVQ
	M4nYl8H+LOvI6dI2ByyJBRQaJoh9iUQKWNRopF9W3zepo4eGs11+zGf+YJkiU3ztb+L8/7v2i51
	UNZNlixK3RJOcB58UfoyEO9zJBiWPq7HdyhaZehkG0A4Cw7S9k4HEisqzcXOYKcbQek3Oyml3E4
	3W
X-Gm-Gg: AZFdTZefcHVznRAU9wu3ygrrhCxo0AglvAZVbt7te8pX2sLyQ2IcMfH3eryAGMdle4m
	ss1a1x4l/nJMmYgrKfRixlQ6KbcdMQ4aNJEVsMUMyCTqkdb2Xj+KoOVb3d/T6os01HqlfWkzgjR
	gx2MHlbNkUbpCzOqH0b7dUMkbu+O93Bi7aJYFVY3yPfWSERskAYWPEiB9+YAgVqFUaCWeiJRkpZ
	Tp2T+PCwkG6fkm55azet0fGHlw2f8GzdhQQYM08znCrwarsDhVKVTjndv7XwaoUirBYPYJJK76v
	tfQ5FU2Z8hfsfAbAI/6jzaDFadIX2odxG7zo7kJTXxeIp21DDZuugiEu3UdrOEs8nLqAXBVnTq9
	zztLUN9GL+Q4Xz3H5Cxqt8bGF/QeX87OLbPFcraltf5hxb5COszSFgFv2PGXEZXwRHKYCZ23mrg
	==
X-Received: by 2002:a05:622a:a586:b0:55d:bcec:fd23 with SMTP id d75a77b69052e-55e98fa9878mr42751041cf.10.1796994034363;
        Fri, 11 Dec 2026 05:00:34 -0800 (PST)
X-Received: by 2002:a05:622a:a586:b0:55d:bcec:fd23 with SMTP id d75a77b69052e-55e98fa9878mr42749801cf.10.1796994033540;
        Fri, 11 Dec 2026 05:00:33 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f6ee118sm4815690f8f.8.2026.12.11.05.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:00:32 -0800 (PST)
Date: Fri, 11 Dec 2026 15:00:30 +0200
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
Subject: Re: [PATCH v2 3/9] clk: qcom: gcc-qcs615: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
Message-ID: <xbkrnl532p7nv6gjzfberxf24ckbhtad47nwglq6f4yhku7ci5@tff6e3aydin2>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-3-9d9ef2e48434@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-3-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX3UxKUh5flYtE
 nKAuKnPSM5cyCErOwGC4eP6fOLsQZJw7vVcJiC4Jke1fgZPKfxzbw7EfPlODDBrypdRHK5ohDjl
 PCh2Y4rFbtK2u+n926M+oXhZxaomk+8=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bf3f4 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: TnozeomXyOsDtxCtkVqPTa92xXAlf4gZ
X-Proofpoint-ORIG-GUID: TnozeomXyOsDtxCtkVqPTa92xXAlf4gZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX8uRaLK3A+h+1
 mPwPsdi/49a5g/EAP+4LP/OpOTIYRV0/v8Ma17TonMZ4imA5pcR0xokf+t6bjZ878q+qlesIBvM
 wN/Sz//4Gf1cA1az2xbErobp0W13SfD42obOgcIbyOQFjbFRKSqSXvl0LL6uCrCoPrnFxpHztn4
 3gCNzFuk9B9HlZzkIh7u6fQ5kUzyYP1soE4OtxrQNVY2RQvvhFGQBcNW8eKQKzWA/l7yTVWlYB9
 CQhFEJ4orvauO/ldrpdE+3AopUfkNs1LtKo7o8AhyUrIvIsLoS0vI1JDsZBS1zBdb3hW8kzJDGs
 NbmWg+v09K+HLlNhNUd8U+pCrndJ9tXYHtxwrxXVgl2o/+aJm9/AKVntMtsU7sbszaFR213dQ5V
 /MBRYkCJHiyZ6MqtanHjVBJTWQEw91Us8VdRZjyMqnDDK3x3SIEPPDnIt255x0rkv6iXQ+qMBPi
 8UlP/eS+e/NG5BH7YWQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_050037_851544_F52CFFF5 
X-CRM114-Status: UNSURE (   9.31  )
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

On 26-12-08 09:15:54, Jagadeesh Kona wrote:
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
