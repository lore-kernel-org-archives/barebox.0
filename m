Delivery-date: Fri, 04 Dec 2026 07:57:07 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xZNEB-0068bL-0F
	for lore@lore.pengutronix.de;
	Fri, 04 Dec 2026 07:57:07 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id E3E932020B1
	for <lore@pengutronix.de>; Fri, 04 Dec 2026 07:57:06 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=gGbN23Kt;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=aub2ruO0;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367426;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=peFzitXPIqLnqluDW0+vyuh/f409RyJfhA2HGf52qFM=;
	b=MUUzaF0owB+Krhzi5XakJ6ASasHoKXUZ18ErwWTfGDyFlSA+F+DyRroU85mjY2bZOFheip
	e3vZjltm16hqCIoBkskC0bShf0UhYOBdPLqsMMbvk3egCcW6oFMaup6tw+//VqQt9nouSI
	z467FDEYbbEewxPWq7vBicvvgunCtgXu3HJXii+NnjlpqnTb4tAyTtvQYy/9aV/pupdRJG
	FT0rI4ewEAZyUHoseRBIHKQ1yt/oOFKLvMgDapaCbeF1WfhLmTanngoT0Mif+1Iwe6izna
	xrXAZehq4xIdjCVDYsZlsZDK8SWh6Wyu1YAH6nqL/dYFKuQMSNXAcKTh+c1Q2A==
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796367426; a=rsa-sha256;
	cv=pass;
	b=NKlrFk2+Lx49UFYvaNs7vcMaMYbtFx+5dkWwRL9GQWlDpZwsSkfmaJJ4gHs5MGxWNRHVyE
	ElLH9g9gbMypGGLSWjtMcXA9xvc/gi4UQPPnEpjkbN5tFy56v2D+hox+qDgPjvEpSlSTXX
	0FYLHvZq2O3kv6WaUhulpD8kfeQtEd5nJyYc72GOsOdOtsssztIgBn/VBDKIV06GLS/ztA
	tcPuJQwlF1lE5rUTa2wOq9NyIticGT7kYiJzf+pL0ltcwp5PuuH57SWGtdqB/vFKKoHXYd
	CgmHigy4Bj5Y44kD15840dS/jzbUeynI0I87kihdXr8+R4OVCB4+awYEbNQOKA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=gGbN23Kt;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=aub2ruO0;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("pengutronix.de:s=20260414:i=1");
	dmarc=none
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=peFzitXPIqLnqluDW0+vyuh/f409RyJfhA2HGf52qFM=; b=gGbN23KtdkrIWa
	5/M+QbtDd8+Jxktl9hXnAcT2oJlu5XGG115he0ysDMBEVzYlihL7KT7Sx7Y0PRgGyoSVFsGYB0mj+
	wHm33F/MXlNhakbgqf8umDE0BKVf9Yi/hZrzh7CCcgINhrptkyHbgfVDkILZdJTiK9v/xmr8zKK2y
	OXDaLcASIKZtCiIlrKWX9T8krlnRrr3CC0MjyHh78kLMgKmqNctsGvg71iWw/q/cWgCZ/q8bSH8uq
	iVfWlj+xs2KAJs556EF+K3MAWjpANIZWI3L3qWTW4bOYHoUA3XavaPXnRRsgT0f9JFkwqFq/7x6IX
	qguY4ms0ge+uuIU3Qg4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNCb-0000000Gr5k-0tZi;
	Fri, 04 Dec 2026 06:55:29 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNCJ-0000000Gr4O-1zFa
	for barebox@lists.infradead.org;
	Fri, 04 Dec 2026 06:55:14 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::28])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8BEC0201A3F;
	Fri, 04 Dec 2026 07:55:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367309;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=peFzitXPIqLnqluDW0+vyuh/f409RyJfhA2HGf52qFM=;
	b=aub2ruO0K8JViKEWyRvtFddJjWEADJ71EXb35bFyfHYwb9T0ekH6OWOAw6v2KCUjb75RII
	F/gC7Ayb3WpnkSOKxs0W0J4iISDIt4t9UhC+3uWIllLQJ4r4pxGg+dGU636vfJESyQZEU0
	wSuYnQzmoNLioxgm1e9iE20Qh3YeGM+edkl4H6160b2XngnBK9bJNh7fDovpk8s1fR2LOH
	GsTRRc+vfgLP1UUp9GPI3CbjshwzH6tIREe8LD7+WMYXxgGiXTIUROaPViVr7CD6eis3rB
	GWuS2NJPiZFNRsHRwSmNOjZPsKv5/AfG80Z0azrG2zGROSfN91A3dSQOZmHM5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796367309;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=peFzitXPIqLnqluDW0+vyuh/f409RyJfhA2HGf52qFM=;
	b=FkQSEoKK7pmpoQmKZ6U32kjZaHP3dg/YJVIXbqZNXi26g/nEFWOPKAQBoAi8hUtADVhLVY
	+YD5HkZr9la8Oynyd8sie48rSK5o+GNmlzybiUBFNp9BVgWQMdVq/n+8k8+M19da+9EmDt
	EQ1Iu3VIAXttQXWMFvtyDv1xk707hFdWg5kMCCA9Z+tZv3XpReE9ugqGBzPhGeR3Wl5/Ir
	qk+3OlZMP95Nc8OXjbsXpNW/Xkw6RI3vuKo/2D4jcmHyuTh4P+LRilF2l4UM6ZWEEKGFmN
	7wdrCpGDiDD2YVyN69wVt9E7Slf3horNN0ytHO8kw9inYwG4q7WAIID3tLOU4g==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796367309; a=rsa-sha256;
	cv=none;
	b=ODjVhOzlYUMqHre5i08OcXkWVE8Xn5TmQZ6CXBMpsdB4D+lG9KQ+O/izXkHNXc44o2AVgl
	LIp7mGVP4M4igaoMowYjRE/Vb2hvD3V+spidfCtF8j1bYa0+nEFXDq6rgz0K6N1AyuM/W8
	h97d9UkGcxkECmifTR6c4linkjSLIvQUeBlzsMkdMvfk3v0ohjK2e8wqvfs4w+NZXCuEFi
	l3OBazehgwK4GwuS8CBsx/sne/yIBvp9K16NLs9uEgPZVRe3zd8OABO0L4tdRD6dI0rhLZ
	/aBxeamqBKem5nu/ExcPEAfW9cfUBWGkujotxgGJxeCgD762HWZOCyR8PtiTBQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id 75DAAFF86F;
	Fri, 04 Dec 2026 07:55:09 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: BAREBOX <barebox@lists.infradead.org>, 
 Michael Tretter <m.tretter@pengutronix.de>
In-Reply-To: <20261201-socfpga-agilex5-cleanup-v1-1-3d5eabb7457a@pengutronix.de>
References: <20261201-socfpga-agilex5-cleanup-v1-1-3d5eabb7457a@pengutronix.de>
Subject: Re: [PATCH] arm: socfpga: simplify soc64_set and fix types
Message-Id: <179636730946.1233650.2450446630664729518.b4-ty@pengutronix.de>
Date: Fri, 04 Dec 2026 07:55:09 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_225513_197094_34D131C8 
X-CRM114-Status: UNSURE (   7.47  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Tue, 01 Dec 2026 12:38:28 +0100, Michael Tretter wrote:
    > There is no benefit in checking the mask and conditionally calling > writel
    instead of delegating the write to the clrsetbits_le32 macro. [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: pengutronix.de]
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 DMARC_MISSING          Missing DMARC policy
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Spamd-Result: default: False [-64.61 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2607:7c80:54:3::133:from,2a0a:edc0:0:1101:1d::28:received];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_THREE(0.00)[4];
	DMARC_NA(0.00)[pengutronix.de];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TO_DN_ALL(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[185.203.200.13:received];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: E3E932020B1
X-Rspamd-Server: mx1
X-Stat-Signature: 4r1athtppt85j71udwwawndosta5aey7


On Tue, 01 Dec 2026 12:38:28 +0100, Michael Tretter wrote:
> There is no benefit in checking the mask and conditionally calling
> writel instead of delegating the write to the clrsetbits_le32 macro.
> Remove the conditionals and always call clrsetbits_le32.
> 
> Since the function only handles u32 values anyway, change the argument
> types to u32.
> 
> [...]

Applied, thanks!

[1/1] arm: socfpga: simplify soc64_set and fix types
      https://git.pengutronix.de/cgit/barebox/commit/?id=48224a9081aa (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



