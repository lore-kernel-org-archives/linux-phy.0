Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB7E606A31D
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 17:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jAmzaaQN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jiRG6rVx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nNzmzq9QCZ9ziYECQmQp3hL2E02ffiC2O00JFee+77E=; b=jAmzaaQN0jEdzrygT2faD2ZbVe
	qgFTNSmAZ2ML93qLWbH8TyN6+bCJ1dekn0JcRftaQATxOWp/EYX6My/oBEKSj0QQTsNISGjORdpLl
	++0UhJe3aVcKbTlz+jc7MDEkvK35P54dRd6LnK83abHWKyZ7aN10lbG1PHbN1+S4vAAF/zVJgsscp
	i4GCI40m5K8SFmO1JS7UPeoNj7TTi0cKU+XdbiVXVW13TeyadTKAMSnao/NQlHRxBmKA7ChsZG8OY
	a58TXkr9RzbUD/8VhXsiY1wG24F1aq2djW+B9MhWnM7WesPDRFfDlAhAueiZDfJXLkrIHXEjz0yPL
	LQq5gxkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWT4-0000000BHv4-26DX;
	Tue, 15 Dec 2026 17:37:38 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWT3-0000000BHuq-0FoV
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 17:37:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3C0C6612A6;
	Tue, 15 Dec 2026 17:37:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91B351F00936;
	Tue, 15 Dec 2026 17:37:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797356255;
	bh=7MlYN44ZLJ9cei19/joaynwol4CBgv/VJrwQH/L3y2A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jiRG6rVxFgTd2oc8AVNkkjhAt1nqSUiVPS63CbNs/no91noorJV1rTm4il5rBY+8T
	 FWlxx7Maq53cV5JyC2kG3x6Oe/bXc2XhB/ZVXsoMnB/rcudGkST8B/SbNRRh5ALXmh
	 TBiKrSlCUWx91jK0GGk7rrspS+bMWnHoUZSizrD9Oq1uBhHrqr1Ocy6oaRy/+fYxrM
	 5YjeQHAdaluW+3CcmNgqueaaHt9XHwax+BL9+MM2EBRo0Pnx0CJ6zC6D705pMqGS8/
	 yP4zDj+oqjZvEBUH1Gx3L13jTvnaIym+aOKOI44V/nht1yGQYjnNUK0EVyzlsMP1O6
	 FsSfXy0O52mcg==
Message-ID: <sashiko-outbox-271171@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 13/14] ARM: dts: qcom: msm8974: add the USB3
 controller and its PHYs
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261215-msm8974-usb3-v2-13-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
 <20261215-msm8974-usb3-v2-13-355309fd8af2@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 17:37:35 +0000
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIEFSTTogZHRzOiBxY29t
OiBVU0IzIFBIWXMgaG9sZCBjbG9ja3MgYWN0aXZlIGFmdGVyIHVzYjMgZHJvcHMKICBWRERDWCB2
b3RlCi0gW0xvd10gQVJNOiBkdHM6IHFjb206IG1zbTg5NzQgVVNCMyBub2RlcyBwbGFjZWQgb3V0
IG9mIHVuaXQtYWRkcmVzcwogIG9yZGVyCi0tCgpjb21taXQgNTI4NjJkZjc0M2Q4YTdjOWVlNGEz
ZGY2ZmFmYTNjMzVhN2JhMDdmMgpBdXRob3I6IERtaXRyeSBCYXJ5c2hrb3YgPGRtaXRyeS5iYXJ5
c2hrb3ZAb3NzLnF1YWxjb21tLmNvbT4KCkFSTTogZHRzOiBxY29tOiBtc204OTc0OiBhZGQgdGhl
IFVTQjMgY29udHJvbGxlciBhbmQgaXRzIFBIWXMKClRoaXMgY29tbWl0IGFkZHMgdGhlIERXQzMg
VVNCMyBjb250cm9sbGVyIGFuZCBpdHMgaGlnaC1zcGVlZCBhbmQgU3VwZXJTcGVlZApQSFkgbm9k
ZXMgdG8gdGhlIE1TTTg5NzQgU29DIGRldmljZXRyZWUuCgo+IGRpZmYgLS1naXQgYS9hcmNoL2Fy
bS9ib290L2R0cy9xY29tL3Fjb20tbXNtODk3NC5kdHNpIGIvYXJjaC9hcm0vYm9vdC9kdHMvcWNv
bS9xY29tLW1zbTg5NzQuZHRzaQo+IGluZGV4IGU0MDVjZjc1NGM1N2EuLmY0MjdjOTJlZWJiMDMg
MTAwNjQ0Cj4gLS0tIGEvYXJjaC9hcm0vYm9vdC9kdHMvcWNvbS9xY29tLW1zbTg5NzQuZHRzaQo+
ICsrKyBiL2FyY2gvYXJtL2Jvb3QvZHRzL3Fjb20vcWNvbS1tc204OTc0LmR0c2kKPiBAQCAtNzE0
LDYgKzcxNCw3MSBAQCBibHNwMl9pMmM2OiBpMmNAZjk5NjgwMDAgewo+ICAJCQkjc2l6ZS1jZWxs
cyA9IDwwPjsKPiAgCQl9Owo+ICAKPiArCQl1c2IzOiB1c2JAZjkyMDAwMDAgewoKW1NldmVyaXR5
OiBMb3ddClNob3VsZCB1c2IzICh1c2JAZjkyMDAwMDApLCB1c2IzX2hzX3BoeSAocGh5QGY5MmY4
ODAwKSwgYW5kIHVzYjNfc3NfcGh5CihwaHlAZjkyZjg4MzApIGJlIHBsYWNlZCBiZXR3ZWVuIHNh
dzMgKHBvd2VyLW1hbmFnZXJAZjkwYjkwMDApIGFuZCBzZGhjXzEKKG1tY0BmOTgyNDkwMCkgaW5z
dGVhZCBvZiBhZnRlciBibHNwMl9pMmM2IChpMmNAZjk5NjgwMDApPwoKVGhlIG90aGVyIC9zb2Mg
Y2hpbGQgbm9kZXMgaW4gcWNvbS1tc204OTc0LmR0c2kgYXJlIG9yZGVyZWQgYnkgYXNjZW5kaW5n
CnVuaXQgYWRkcmVzcyBwZXIgRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2R0cy1j
b2Rpbmctc3R5bGUucnN0LgoKWyAuLi4gXQoKPiArCQkJY2xvY2tzID0gPCZnY2MgR0NDX1NZU19O
T0NfVVNCM19BWElfQ0xLPiwKPiArCQkJCSA8JmdjYyBHQ0NfVVNCMzBfTUFTVEVSX0NMSz4sCj4g
KwkJCQkgPCZnY2MgR0NDX1VTQjMwX1NMRUVQX0NMSz4sCj4gKwkJCQkgPCZnY2MgR0NDX1VTQjMw
X01PQ0tfVVRNSV9DTEs+Owo+ICsJCQljbG9jay1uYW1lcyA9ICJjZmdfbm9jIiwKPiArCQkJCSAg
ICAgICJjb3JlIiwKPiArCQkJCSAgICAgICJzbGVlcCIsCj4gKwkJCQkgICAgICAibW9ja191dG1p
IjsKPiArCQkJYXNzaWduZWQtY2xvY2tzID0gPCZnY2MgR0NDX1VTQjMwX01PQ0tfVVRNSV9DTEs+
LAo+ICsJCQkJCSAgPCZnY2MgR0NDX1VTQjMwX01BU1RFUl9DTEs+Owo+ICsJCQlhc3NpZ25lZC1j
bG9jay1yYXRlcyA9IDw2MDAwMDAwMD4sIDwxMjUwMDAwMDA+Owo+ICsJCQlyZXNldHMgPSA8Jmdj
YyBHQ0NfVVNCXzMwX0JDUj47Cj4gKwo+ICsJCQlwb3dlci1kb21haW5zID0gPCZycG1wZCBNU004
OTc0X1ZERENYPjsKPiArCQkJcmVxdWlyZWQtb3BwcyA9IDwmcnBtcGRfb3BwX25vbT47CgpbIC4u
LiBdCgo+ICsJCXVzYjNfaHNfcGh5OiBwaHlAZjkyZjg4MDAgewo+ICsJCQljb21wYXRpYmxlID0g
InFjb20sbXNtODk3NC11c2ItcGh5LWhzIjsKPiArCQkJcmVnID0gPDB4ZjkyZjg4MDAgMHgzMD47
Cj4gKwkJCWNsb2NrcyA9IDwmZ2NjIEdDQ19VU0IzMF9NT0NLX1VUTUlfQ0xLPiwKPiArCQkJCSA8
JnJwbWNjIFJQTV9TTURfWE9fQ0xLX1NSQz47Cj4gKwkJCWNsb2NrLW5hbWVzID0gInJlZiIsCj4g
KwkJCQkgICAgICAieG8iOwo+ICsKPiArCQkJI3BoeS1jZWxscyA9IDwwPjsKPiArCj4gKwkJCXN0
YXR1cyA9ICJkaXNhYmxlZCI7Cj4gKwkJfTsKPiArCj4gKwkJdXNiM19zc19waHk6IHBoeUBmOTJm
ODgzMCB7Cj4gKwkJCWNvbXBhdGlibGUgPSAicWNvbSxtc204OTc0LXVzYi1waHktc3MiOwo+ICsJ
CQlyZWcgPSA8MHhmOTJmODgzMCAweDMwPjsKPiArCQkJY2xvY2tzID0gPCZnY2MgR0NDX1VTQjMw
X01BU1RFUl9DTEs+LAo+ICsJCQkJIDwmcnBtY2MgUlBNX1NNRF9ESUZGX0NMSz47Cj4gKwkJCWNs
b2NrLW5hbWVzID0gInJlZiIsCj4gKwkJCQkgICAgICAieG8iOwo+ICsKPiArCQkJI3BoeS1jZWxs
cyA9IDwwPjsKPiArCj4gKwkJCXFjb20scngtZXEgPSA8Mz47Cj4gKwkJCXFjb20sdHgtZGVhbXAt
M181ZGIgPSA8MjI+Owo+ICsKPiArCQkJc3RhdHVzID0gImRpc2FibGVkIjsKPiArCQl9OwoKW1Nl
dmVyaXR5OiBNZWRpdW1dCkNhbiBydW50aW1lIHN1c3BlbmQgb2YgdXNiMyBkcm9wIHRoZSBNU004
OTc0X1ZERENYIG5vbWluYWwgT1BQIHZvdGUgd2hpbGUKdGhlIFBIWXMga2VlcCB0aGUgc2hhcmVk
IEdDQyBjbG9ja3MgYW5kIFJQTSBYTy9kaWZmIGNsb2NrcyBlbmFibGVkPwoKSW4gaG9zdCBtb2Rl
LCBkd2MzX3N1c3BlbmRfY29tbW9uKCkgc2tpcHMgZHdjM19waHlfZXhpdCgpIGFuZCBjYWxscwpw
aHlfcG1fcnVudGltZV9wdXRfc3luYygpIG9uIGJvdGggUEhZcy4gIHFjb21faXBxODA2eF91c2Jf
cGh5X3Byb2JlKCkgaW4KcGh5LXFjb20taXBxODA2eC11c2IuYyBuZXZlciBlbmFibGVzIHJ1bnRp
bWUgUE0sIHNvCnBoeV9wbV9ydW50aW1lX3B1dF9zeW5jKCkgcmV0dXJucyAtRU5PVFNVUFAgYW5k
IGxlYXZlcyB0aGVpciBjbG9ja3Mgb24uCgpkd2MzX3Fjb21fc3VzcGVuZCgpIHRoZW4gZHJvcHMg
b25seSB0aGUgY29udHJvbGxlcidzIHJlZmVyZW5jZXMgdG8KR0NDX1VTQjMwX01BU1RFUl9DTEsg
KDEyNSBNSHopIGFuZCBHQ0NfVVNCMzBfTU9DS19VVE1JX0NMSyAoNjAgTUh6KSwKbGVhdmluZyB0
aGVtIGVuYWJsZWQgYWxvbmcgd2l0aCBSUE1fU01EX1hPX0NMS19TUkMgYW5kIFJQTV9TTURfRElG
Rl9DTEssCndoaWxlIGdlbnBkX3J1bnRpbWVfc3VzcGVuZCgpIGRyb3BzIHVzYjMncyBNU004OTc0
X1ZERENYIHZvdGUgdG8gMC4KClNpbmNlIHVzYjMgaXMgdGhlIG9ubHkgcnBtcGRfb3BwX25vbSB2
b3RlciBvbiBNU004OTc0X1ZERENYLCBWRERfQ1ggY2FuCmRyb3AgYmVsb3cgdGhlIG5vbWluYWwg
Y29ybmVyIHdoaWxlIHRoZSBjbG9ja3MgYW5kIFBIWXMgYXJlIHN0aWxsIGFjdGl2ZSwKcmlza2lu
ZyBoYXJkd2FyZSBpbnN0YWJpbGl0eSBhbmQgYmxvY2tpbmcgWE8vZGlmZiBjbG9jayBwb3dlciBz
YXZpbmdzLgoKRW5hYmxpbmcgcnVudGltZSBQTSBpbiBwaHktcWNvbS1pcHE4MDZ4LXVzYiB0byBn
YXRlIHRoZSBQSFkgY2xvY2tzIG9uCnN1c3BlbmQgd291bGQgcHJldmVudCB0aGlzLgoKLS0gClNh
c2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIx
NS1tc204OTc0LXVzYjMtdjItMC0zNTUzMDlmZDhhZjJAb3NzLnF1YWxjb21tLmNvbT9wYXJ0PTEz
CgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9y
ZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
